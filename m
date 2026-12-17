Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512981;
	b=afFyekCOVKV3Q7PK9K4Ko2zrC9xjPTSrWuJ2Y8nD+jX+YFqNPnxqkzlFL/rdgfwKHMwg
	 lhW8dvZaF0oaXLLbg20opRph3/+B09HdogBVhFGi5ymw2kzJsA7mp3Y3OHMJRhfmMg4W2
	 Ljq9eJCs+V1anycfV7XLo1tpv0FEdUnkbDL/dYh71y9YJ6meqRyUtk9VID698KtdEvArA
	 Oh3GJchpTLk9osB6s2/QSYo6sYgJgnfaAtpDkoY4jwG0Xug5pY9o7G5R7xOm/fiTySe+a
	 fQOaFpJBxxN+W/zWpoibvPO2rHtVOcYctMxhqp5b5q3QexdX4eQnUQGsY1Pu2VSDS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
	b=jXnIcSnMO3uMD/PEdxCwGdzb4+zsLo+Kx0eaBI61vnp5v3qq+4Kd+dlku1KSyQRIRbO9
	 yRYKsmFck9AfoxL41bE1prWTHe5LJFaRA+EGyl/pGTMXJQA2YrYvc/lVdhduMFP2Fhmfg
	 Kpkn3gpc3bw4IIC52NwQXviQx4r2odw53KKu8nwKYY8exjOYARWwMGG4LyW6Zdzt5z8AW
	 7QAFvKe53Jt2tfRY4WssmIiUa3Y14ClD9QpS+b3m98EseDVZDk5fvz8DOZP2OQvfvcuc6
	 PAxX53s9G/IlJ5+trnjZx0pv+R93XtkXfEmc/HrJYr9DkM4KP6zYF4QZ4OfoqvUhFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=jfZvPDfD;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2517E606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 13:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2517E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=jfZvPDfD
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so575468f8f.2
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 05:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797512979; x=1798117779; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=jfZvPDfDGFqdxUhIGU+XX4w19M0QBoSgH+TkKbwsIS1ecVxXJ5ZtDV9B0trBYxksyl
         P/XHOGJtLxYVz7Fk6EmoSW1GaqBXCU/4TdCw4BnHB9xcEYKhhBuhhUVxZZPvEwjpHraj
         pfNqj/sQZu2shuwiqyaoPisriMbF1YDPCm4n0lJ2dkvlNWBACwDO5DzEoZfm6i1h214K
         h3x0iZMrnW07ZjHNkqMTZRfaQYwGE0yOsH3IFHVU9U8MTPJPwwsmS/ODQN/QpLU12UxK
         rWGY3cm8Y6p3ZkRvLPItSP9jPiQ+rPsDfVglTp1FtwxAYkTrmfJQQbzhik9HkghDX5io
         XeJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512979; x=1798117779;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=nl+jski9vuV8+D367T/mywKVdgsAFCLvOPW42aQ/sta7h+bGhzQ70SmQLjv3tiw6KS
         czRILQZzVPXzGyvl373Sfnp9C+t9l1Q0LEr4qSuCLJ/acb8UKvhsJBLDLSuwkNWvahqd
         /Yhh4wvCET/n4G+9O+OsITYWlgTmpZOzvHufUxHnBWYuQiin73EAlRnXPfte62LkzExw
         6S36q2lBz96tfOXTCQ0ya7OgElLG7yZg8Qth200b/vc6F5GOkh11kURuMUMxgEjI6ri8
         iE1aU+E/wNYGVqee0BVLN4Bt4VWxB/cckpjoplynXhRdAc3Vy6w/CWwF1IIvl9JX/+oL
         +GMw==
X-Gm-Message-State: AB4q+uGIiaRdfdaW6jKRNKfEGLi5d/xaZ6fdPH9oSeTbRjz7pdH/tlZi
	c9YljLrz/oG8tXsV0yPl3p/VcSutZ+kofcVvQUp7kHtscThR+wCxg1Qjv59mXBg=
X-Gm-Gg: AZFdTZdNj3TVvS3dATUh6JSEGxGJHIf5sqjPYcSVA0qT1Q78qDbtsCK7UAuBACLSvHD
	Qvtws2Pn5+PYJSVSC32sqPtUZJ41ITl+jGzxEAZ4/WXNYX5HioEahziKfE/j2VBYnlN3NiV+eHW
	iLFFVoiGAM8rlpLk3JH6Mwx1y0k177uzTBabFls8s2zhmrYbwKQysMsq+WEULfL9ZHkHHGlbqdh
	oa3wSz2PJWVURT9ZV4c2fstRwJPNor1VHhQdAS2sPGG5ISG5SKq7R6C7lna8zF+7+e3tvIfJpjU
	8tuEOTcaV1+zBrxfi+YEXFwrXfAil/mTWz9IQ08BQNQVRhCNuqiSVjiyK9r/DLWoQjwy33kfEto
	VNrbLMJ/XILQ7JTLK1l67lTNqcSjolRqtsNuL8+1WdURbyf4Wl1iSyYo0xYJ+StzPnUrbrOe52M
	jtm/2nFLKA6qDsYQ30Ml4NNj+XlAR0tXdr8v0C3Iw60GtjMBb+K5criEpTSPtdVD9NRWOas6ssR
	ClRRdCMQqH0LBqzfHjz0v+7dLSIBLD/WbKJbxk7IX0uwTO3XnQjBPIxVBW1DQ1/KPkGlPSaqMDR
	XQstmsoo4vGfQABch9L0fREIqZ+ZxSGoVqt0HOtYLN5cusqK848i/H82/hPNUpsRHs4b8XDrM/F
	aqMNsHT8dhEgJVrUvEFac38My
X-Received: by 2002:a05:6000:5c1:b0:4ec:6816:7c78 with SMTP id ffacd0b85a97d-4ec68167d53mr2110944f8f.26.1797512979328;
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm6105481f8f.49.2026.12.17.05.09.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Message-ID: <c5f38f06-a2b2-49ba-bbd4-0756b2691031@googlemail.com>
Date: Thu, 17 Dec 2026 14:09:38 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:35 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
