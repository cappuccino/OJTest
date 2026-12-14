@import "../Frameworks/OJUnit/OJAssert.j"

@implementation OJTAssertTest : OJTestCase

- (void)testThatOJTestCaseAssertsTrue
{
    OJTAssertTrue(YES);
}

- (void)testThatOJTestCaseFailsOnAssertTrue
{
    [OJAssert assertThrows:function() {OJTAssertTrue(NO);}];
}

- (void)testThatOJTestCaseDoesAssertsNotEqual
{
    var objectOne = "A";
    var objectTwo = "B";

    OJTAssertNotEqual(objectTwo, objectOne);
}

- (void)testThatOJTestCaseDoesAssertsNotEqualWithMessage
{
    var objectOne = "A";
    var objectTwo = "B";

    OJTAssertNotEqual(objectTwo, objectOne, @"Object one should have not equaled object two!");
}

- (void)testThatOJTestCaseDoesFailOnAssertNotEqualWhenObjectsEqual
{
    var objectOne = "A";
    var objectTwo = "A";

    [OJAssert assertThrows:function(){OJTAssertNotEqual(objectTwo, objectOne)}];
}

- (void)testThatOJTestCaseAssertsNull
{
    [OJAssert assertNoThrow:function(){OJTAssertNull(nil)}];
}

- (void)testThatOJTestCaseFailNotSameHandlesNullInputCorrectly
{
    try
    {
        OJTAssertFailNotSame(null, null, null);
    }
    catch (e)
    {
        [OJAssert assert:@"expected same:<null> was not:<null>" equals:e.message
             message:@"failNotSame did not handle null input correctly"];
    }
}

- (void)testThatOJTestCaseFailEqualHandlesNullInputCorrectly
{
    try
    {
        OJTAssertFailEqual(null, null, null);
    }
    catch (e)
    {
        [OJAssert assert:@"expected inequality. Expected:<null> Got:<null>" equals:e.message
             message:@"failEqual did not handle null input correctly"];
    }
}

- (void)testThatOJTestCaseFailNotEqualHandlesNullInputCorrectly
{
    try
    {
        [OJAssert failNotEqual:null actual:null message:null];
    }
    catch (e)
    {
        [OJAssert assert:@"expected:<null> but was:<null>" equals:e.message
             message:@"failNotEqual did not handle null input correctly"];
    }
}

- (void)testThatOJTestCaseMatchedRegex
{
  var longStringWithComlicatedInput = "abc123ABC";

  [OJAssert assertNoThrow:function () {
    OJTAssertMatches(longStringWithComlicatedInput, "\\d+AB");
  }];
}

- (void)testThatOJTestCaseDoesNotMatchRegex
{
  var longStringWithComlicatedInput = "abc123ABC";

  [OJAssert assertThrows:function () {
    OJTAssertMatches(longStringWithComlicatedInput, "\d+AB");
  }];
}

- (void)testThatOJTestCaseDoesAssertApprox
{
    var actual = 1.2;
    var expected = 1;

    OJTAssertApprox(actual, expected, 0.2);
}

- (void)testThatOJTestCaseFailsApprox
{
    var actual = 1.2;
    var expected = 1;

    [OJAssert assertThrows:function(){OJTAssertApprox(actual, expected, 0.1)}];
}

- (void)testThatOJTestCaseDoesAssertApproxPoint
{
    var actual = CGPointMake(110, 90);
    var expected = CGPointMake(100, 100);

    OJTAssertApproxPoint(actual, expected, 10);
}

- (void)testThatOJTestCaseFailsApproxPoint
{
    var actual = CGPointMake(110, 89);
    var expected = CGPointMake(100, 100);

    [OJAssert assertThrows:function(){OJTAssertApproxPoint(actual, expected, 10)}];
}

- (void)testThatOJTestCaseDoesAssertApproxSize
{
    var actual = CGSizeMake(110, 90);
    var expected = CGSizeMake(100, 100);

    OJTAssertApproxSize(actual, expected, 10);
}

- (void)testThatOJTestCaseFailsApproxSize
{
    var actual = CGSizeMake(110, 89);
    var expected = CGSizeMake(100, 100);

    [OJAssert assertThrows:function(){OJTAssertApproxSize(actual, expected, 10)}];
}

- (void)testThatOJTestCaseDoesAssertApproxRect
{
    var actual = CGRectMake(110, 90, 110, 90);
    var expected = CGRectMake(100, 100, 100, 100);

    OJTAssertApproxRect(actual, expected, 10);
}

- (void)testThatOJTestCaseFailsApproxRect
{
    var actual = CGRectMake(111, 90, 110, 90);
    var expected = CGRectMake(100, 100, 100, 100);

    [OJAssert assertThrows:function(){OJTAssertApproxRect(actual, expected, 10)}];
}

@end
