Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399832;
	b=oUE+hsQRh5WTrZQHA/JVkT7X3julPX7ev+zet0HF7wQwas2EwdZ8KS77vAMvICWFmSjg
	 aCqBcgMzr8A9cDO3v3qnDYDWZCcBQyhTM439ZFseJuuQMP3vh3Irq3e1TnR7f4rpehOg0
	 P562bMfLLKUOb65CAN1Apq3LpZErmDZCpPo86yGSRhDgHn43qKKGoS0Ha/9yNTNnPZWkB
	 85UUUPg9ZKOxzmw1DxZBw8bGlgce6VfW4Y1eZrxC1ciKi+jWRz8gxJJmDeWl6/9If8ugx
	 ZDziTM9FDmU2fghCK/cjcMdqUBxBTTrWpiw/dPHD2IbUk/JhX+jiLcBFM5g9IlNuEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
	b=OdvsIphxFdGF/2rSi7uwHCTX6fBWCHsayo0jMjiP3hhcg8fVTO2W9+wKJOBOxZeiUDIs
	 HrXY0qocSbYnVnyqGPVO++0xYNNfrP8HCGm6QGl8LWXfi44Za6RNDsNji3a+x/ighPopH
	 R5sX7BivHEKdT4VzNvdMKRcIzsMAjGNJcWpgPjb+xZPSWJWS2vw1TizK78j8QOUpts+G6
	 GmepzL3Go1zoWAzYP6/ChwVqGAUXyWCcDFnPwNIRL7GKRTg1Ds7u0ndwXAjayyOb0/SOV
	 wKZa3oOI0DQQ99H4IAaTfj44P22JaCYj9c2ahKFBzWpXSmycn8U1nthbW/05A7rjH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umPreTXb;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700FC606A322
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 15:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umPreTXb
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so186891466b.2
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 07:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399831; x=1797004631; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
        b=umPreTXbh+4O3vaLPANO63BXfHp/HgHmZjSVI7QWRmI0Bxkj16NqrGb4IvO614WWuq
         Ror0F+XgJINqs8/8QEaUZXHBcJR6fw6HTp4vTr6bdSYrG/gZhjgqFiYtsAWjz+wMepLb
         6D5rYxqRXvcvPNrCffWwEjnf8+X8Z/3XqUXouJOp8dWl+ntCiHvHeqD+zAhCSOErGvcz
         YBS06VhUUJ9u163DGJnjEkID67wM0CWCZIt2dTrkJdEBpWrJRjlPjQzBe+HFJPlpz+aA
         Hhjp9xYwb/f9ikImRZfCQ6koDkjzEBcZpIzC46JXAWVUr2Alit6gIUlPfHtmvLAkJpw8
         eepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399831; x=1797004631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
        b=z+IIVGu7empKEKDG5Yw6Iq7w6IwRihCL/ZIYXyEVfBClcbg3zlXZokATDngJ6q1pEj
         qvCaTEu40wTgZjYtEFctuw0CP5R+wN5eX2jz4EatKV2ooxkwL05ee4REbM0HNgHqwb5v
         el5ilnzVwpfcQQei/ocb1jWql3tHQWmNKLdUj+k4vttcS4DfIKe6H9akkXOzR9thAhn1
         zA+ZkGq5+w75Dr48KhcMhjOQLMZpwd9xKyp2K4t7CYkO29m5bw2UTihB6x/Odss5Ej9Y
         9KJmfSNi2+fWFt85noPuRmr3c+5ghkenQaOxpGBZobErA9vgMsMpNtCgi5bo2+XYqnZv
         npog==
X-Forwarded-Encrypted: i=1; AL+hErF7Gjc906+NDniXA1T9jXWiy3seRBghEaeALCOhp0oB2llp+XzUaJQTIRmgaiUWsofopIrRjfxY@lists.linux.dev
X-Gm-Message-State: APuU4Z9KjOSJj8wzcN5B2fZLMCYGr9bjaklHGXUpFnHfK0O4ZovAS8R4
	0vp+Us5G+u1hr9SF9GwSJBGRrQn4ROXjQES+kAxLTe9Ds+ve8Z23GmFE
X-Gm-Gg: AZFdTZcaYD2peGqtyObcFs6mZ163D1ad0wY0DklQ0MxBHPZDwFKUIiByTGR07+Q4eTI
	gqqs1ExFjbK3jEyo+uibki1Oywl7ZdG2LBzYn6unbe1T79u8v5imxBvBEVveHdXG05P2r6zXvJ/
	wAHJfEbWelgT0vgY7CUzamOjkNc564QGpMSJCUP1Mp9VT+mRRISknOBrQpKznE97HZnKaIfaMPg
	gmjuAdSSVykRPGjUPdp8VDP6w61QWyFzJ/rhbU1M99ZorNS5SPWSBzM6O76DUVlUlU9DZKEN+F4
	rTAY3yitGx3v05nPd3XgR/HK0ULXJH7hByNuWrZkidhkaoxHn5SabwJ0WSDCX4N1aaHw55bBBsO
	cB2MXC2sTw/5rHMrwOlqQPDCGXJ3Ox7ewAyaKJAGZWgme0h3FUzxsH0h2/MXIUfVUAwxzZimWqj
	s/zTKul5vd7vcPDggLwwc9o0wg2M0SYoF9pjyj7age6Iite3jprgAlGaai/FcHgH4ZCS/zOyK2m
	Rl3vyO498L6u59H/ljYn0h2ZC6llfRP84K06zAZGxCiK+M2F+UucWPW9aga9nlEm0VA0KMz5QFa
	ELdYIUQd+V9LfO610EDOWAmlxrfgdGQ=
X-Received: by 2002:a17:907:1c87:b0:c31:9a1c:de76 with SMTP id a640c23a62f3a-c52624e5626mr178065066b.14.1796399830837;
        Fri, 04 Dec 2026 07:57:10 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b40075dsm135370466b.54.2026.12.04.07.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:57:10 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	patches@lists.linux.dev,
	linux@roeck-us.net,
	ricardo.neri-calderon@linux.intel.com,
	sashal@kernel.org
Subject: Re: [PATCH 6.1 0233/1059] hwmon: (coretemp) Return -ENODATA for invalid temperature readings
Date: Fri,  4 Dec 2026 18:56:52 +0300
Message-ID: <20261204155654.68274-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100650.308201234@linuxfoundation.org>
References: <20261204100650.308201234@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 06:56:04PM +0900, Greg Kroah-Hartman wrote:
> [ sashal: adapted show_temp() to the older rdmsr_on_cpu/sensor_device_attribute code, adding a separate temp_valid field since the existing valid flag means cache populated. ]

I compared this with upstream f63aaa529cbc and with coretemp.c in
linux-6.1.y. Keeping temp_valid separate from the existing valid flag is
right, as that flag only tracks whether the cache has been filled. The
first read always reads the MSR, so the zeroed temp_valid is never
returned. show_temp() is the only reader of tdata->temp.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
