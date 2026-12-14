<?php
declare(strict_types=1);

function random(): float
{
    return \mt_rand() / (\mt_getrandmax() + 1.0);
}
