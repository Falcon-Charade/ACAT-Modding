class Cfg3DEN
{
    class Attributes
    {
        class Default;
        class Title: Default
        {
            class Controls
            {
                class Title;
            };
        };

        class ACAT_AttributeHeading: Title
        {
            attributeLoad = "";
            attributeSave = "";

            class Controls: Controls
            {
                class Title: Title
                {
                    text = "";
                };
            };
        };
    };
};