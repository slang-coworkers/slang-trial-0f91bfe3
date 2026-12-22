//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

// A `throw` statement, like every other non-block statement, must be
// terminated by a `;`. Omitting it used to compile silently.

enum MyError
{
    Negative
};

int f(int n) throws MyError
{
    if (n < 0) throw MyError.Negative // missing ';'

    return n;
    /*CHECK:
    ^^^^^^ unexpected token
    ^^^^^^ unexpected identifier, expected ';'
    */
}
