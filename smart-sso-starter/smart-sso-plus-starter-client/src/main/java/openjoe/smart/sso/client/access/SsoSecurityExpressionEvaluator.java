package openjoe.smart.sso.client.access;


import openjoe.smart.sso.base.entity.TokenPermission;
import openjoe.smart.sso.client.util.ClientContextHolder;

import java.util.ArrayList;
import java.util.List;

/**
 * Spring Security PreAuthorize 风格表达式解析器
 *
 * @author wency_cai
 */
public class SsoSecurityExpressionEvaluator {

    /**
     * 执行表达式
     */
    public boolean evaluate(String expression) {
        if (expression == null || expression.trim().isEmpty()) {
            return false;
        }
        Parser parser = new Parser(expression);
        return parser.parseExpression();
    }

    /**
     * 表达式解析器
     */
    private static class Parser {
        private final List<String> tokens;
        private int index = 0;

        Parser(String expression) {
            this.tokens = tokenize(expression);
        }

        /**
         * expression
         * <p>
         * A || B
         */
        boolean parseExpression() {
            boolean result = parseAnd();
            while (match("||")) {
                boolean right = parseAnd();
                result = result || right;
            }
            return result;
        }

        /**
         * and
         * <p>
         * A && B
         */
        boolean parseAnd() {
            boolean result = parseUnary();
            while (match("&&")) {
                boolean right = parseUnary();
                result = result && right;
            }
            return result;
        }

        /**
         * unary
         * <p>
         * !A
         */
        boolean parseUnary() {
            if (match("!")) {
                return !parseUnary();
            }
            if (match("(")) {
                boolean result = parseExpression();
                expect(")");
                return result;
            }

            return parseFunction();
        }

        /**
         * 函数
         */
        boolean parseFunction() {

            if (index >= tokens.size()) {
                throw new IllegalArgumentException(
                        "非法权限表达式"
                );
            }

            String function = tokens.get(index++);

            if (index >= tokens.size() || !"(".equals(tokens.get(index))) {
                throw new IllegalArgumentException(
                        "非法函数：" + function
                );
            }

            index++;

            String argument = null;

            if (index < tokens.size() && !")".equals(tokens.get(index))) {
                argument = tokens.get(index++);
                // 去掉字符串引号
                argument = removeQuote(argument);
            }

            expect(")");

            return executeFunction(function, argument);
        }

        /**
         * 执行权限函数
         */
        boolean executeFunction(String function, String argument) {

            TokenPermission authentication = ClientContextHolder.getPermission();
            if (authentication == null) {
                return false;
            }

            return switch (function) {
                case "hasRole" -> hasRole(
                        authentication,
                        argument
                );
                case "hasAuthority" -> hasAuthority(
                        authentication,
                        argument
                );

                default -> throw new IllegalArgumentException(
                        "不支持的权限函数：" + function
                );
            };
        }

        boolean hasRole(TokenPermission authentication, String role) {
            if (role == null) {
                return false;
            }

            if (authentication.getRoles().contains(role)) {
                return true;
            }
            return authentication.getRoles().contains("ROLE_" + role);
        }

        boolean hasAuthority(TokenPermission authentication, String authority) {

            if (authority == null) {
                return false;
            }

            return authentication
                    .getPermissionSet()
                    .contains(authority);
        }

        boolean match(String token) {

            if (index < tokens.size() && token.equals(tokens.get(index))) {
                index++;
                return true;
            }

            return false;
        }

        void expect(String token) {
            if (!match(token)) {
                throw new IllegalArgumentException("缺少：" + token);
            }
        }

        static String removeQuote(String value) {
            if (value == null) {
                return null;
            }

            if (value.length() >= 2) {
                char first = value.charAt(0);
                char last = value.charAt(value.length() - 1);

                if ((first == '\'' && last == '\'')
                        ||
                        (first == '"' && last == '"')) {

                    return value.substring(1, value.length() - 1);
                }
            }

            return value;
        }

        /**
         * tokenizer
         */
        static List<String> tokenize(String expression) {

            List<String> result = new ArrayList<>();

            StringBuilder current = new StringBuilder();
            boolean quote = false;
            char quoteChar = 0;

            for (int i = 0; i < expression.length(); i++) {
                char c = expression.charAt(i);
                if (quote) {
                    current.append(c);
                    if (c == quoteChar) {
                        quote = false;
                    }
                    continue;
                }

                if (c == '\'' || c == '"') {
                    quote = true;
                    quoteChar = c;
                    current.append(c);
                    continue;
                }

                if (Character.isWhitespace(c)) {
                    flush(current, result);
                    continue;
                }

                if (c == '(' || c == ')') {
                    flush(current, result);
                    result.add(String.valueOf(c));

                    continue;
                }

                if (c == '&' && i + 1 < expression.length() && expression.charAt(i + 1) == '&') {
                    flush(current, result);
                    result.add("&&");
                    i++;
                    continue;
                }

                if (c == '|' && i + 1 < expression.length() && expression.charAt(i + 1) == '|') {
                    flush(current, result);
                    result.add("||");
                    i++;
                    continue;
                }

                if (c == '!') {
                    flush(current, result);
                    result.add("!");
                    continue;
                }
                current.append(c);
            }
            flush(current, result);
            return result;
        }

        static void flush(StringBuilder builder, List<String> result) {
            if (builder.length() > 0) {
                result.add(builder.toString());
                builder.setLength(0);
            }
        }
    }
}