Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956167;
	b=SkoM6XPPi+KtvfHSZ2xQ+Ua5IoypsSJeDNyT2XpbRLB6CzVTBmn6Wno+QJVZg+HRduc0
	 +8Sh/5I1PB/sQ5bcGz2dlCcOfPyAJjCi2BT8XDI/D5nW/6dhu6rh3HOxJhA+uRnXgN6eo
	 N1i9hBRAIQCKnuZC+VBhrMIyR06i6rs1Vq5q3EFIU6bsHH68Ge84VjF4Z78jGnxGtxn8C
	 HC+lQe72RUR0VtlwWi45l1Dorj7xt4WEDyMuWn9FC/sQzEjWRvaoLG1C3kpr9zoPJlulv
	 wTxVGSzp6fhlnfGK7iV/eeQwIfd++ISpPz9abyQQmCNy2Fl42RaCGwOlsuF0eGo1mQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:To:Cc:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
	b=UxGP+crQazDNKuWlM3trJy2I6F54VpOg+5Cv17ofTUm4a1jeBvsT1tgB8ojR/9JuGqdX
	 9QaH4XeqbDpblw5Ka+2e0yOFHPXKwvwF61OGm6M5ZEMU+tUpuEjP6IvAKZf105sAxV/Ga
	 Da/7fr8nGXxeCJi40aegyCsX4VXzliWcXmOBChqEXmyAYThQBq6Wc9NKYcZONaDgJThRL
	 0bjKR0KhBR8aWxtjER4mxrpiZ8Tj7V7NzsRkYIEympKbwSiob1Aqx0E6erb0NoBKdVmMc
	 BNyPtAbF5o2OLgp4V3Kc9xO5KhsJa0DaAaTqnYbrtJljpQAsJfArTdRiGENppxK7v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqd9zand;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4119C606A323
	for <patches@lists.linux.dev>; Sun, 29 Nov 2026 12:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4119C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqd9zand
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d725440so85114411cf.0
        for <patches@lists.linux.dev>; Sun, 29 Nov 2026 04:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795956165; x=1796560965; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=fqd9zandEN29utPx7hdodqs4pVL180P79PGDqErPsLdjCzsMP1ijVMAaiqvDwpixHG
         K9qmhCgIssOF9fdvYymmdKKnP21ItpnheIKSm4r+IsfvLKf3hVCxzCum2c3/bmiFQg0Y
         vWWdLKwBrDuldEJPLs0CqMNkYqMiep8kFmbWSmGhIwLqdQj0LDc2NCB9ATBTckPWW39P
         QfCI8v242S2EiKnT9acv9ipF2N4Cs4MK9wroNTbrD2fHE9rDqC9QbwWnJoeW9YTNoY/l
         zyDsvG79vcmpDFkn5ozNfWJulrvicmF34DlqPG2fZtbVC63xa9Gp4jpg+IvhiRypUCsf
         fIhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956165; x=1796560965;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=nKT31FhTw4V+7cTpBZV6SruBThXGfeQaNoJk388tjdqgEfIbbbZLJPfgXD94XI3Omr
         IogGMJsCid6G9vg2a1DTJCE/gap0I2Y6MyAxu9Y5J/hzOoGVLcz3ErYl8ykc/juX+7oM
         KSbXjcpV8ZgeHIin5NQv5P8E1gTMwDnzwTRmq4eqtcQ0Nh33sMVfrbXvlDmDDLMTAAWQ
         CyDxIUAou/y5rRaP5Jasdn+JybDn5geNrsXTuK+3zoMBiIcbDwxqjR5t2ybk3M1kRlxZ
         mt/uNFulVB2MejOX6EXsiSNmWI0N2DPuFFynOauldrZovW1DT/ycw22WYmhmeXsmYFHe
         1ydg==
X-Gm-Message-State: APuU4Z9/PGEmBVaDNrQSH40DzMc5+VDbLI66d8m2hRvsJF1XM1ifgORW
	jelJp9aW++Q/JygRRuPDXEyI671VkuqqV91YPA7Er/LJZCMV0o9Le1M=
X-Gm-Gg: AZFdTZcuRGuQgAnIQVyqd1pSZl8nicHhYwVZq4gPBfjH9DQPI2wCyXJrpkhuNXF55VE
	ZeLV7dwqxDvD3EfacP7MbzHFIjERCGSKc/uBgId5SnGisl7w856wRGTQ/V2/TaXFT1BErlKbee6
	8ZhGc0MIkKC1nuKq48BhrjAb+2AkeIvhhY12TkOOWF6xoBF1M3skdTER5B1dEk3c26YMnSNYHL0
	bd6Wckx5wUj0dycW+gZVf476N4T05VZ/oPrtxR64zrRwvWDl6DyAksg973xlbI0XLfBO8VWKXXB
	+XilGTtubURqlgCEc2ArgOQCNxEM872qSEBb1nUSSe2/OeZGV3veorPimybLYXWcUnp92UclpAC
	jbUVy2fxNM3NFsOWVFpYMj74nMGqeuLnaGvd9n2J7l298rdFn2kjEeJ+ettRuvhQNBYP4bGeTCh
	3ohOvyrLqsL4ug2PxOZcZl8ID/K/WG9WS5FW19avsTYU/H0FodHv8yxcKosgw2l/pywc1P2g85I
	NB2vflwc0pAp/FzvcKdsXqOmCFPoWk41pspELNVsuFJYkrrc54JfZxaC/HrXBHOfNAslmQY8Oo7
	EAMIs9g35Id1PLHPTNxUeP0tB9oguxkeGh5HGlPnB4a6YbVI6Sj8sP6Z3+2pYH0=
X-Received: by 2002:a05:622a:1386:b0:536:6ee1:a106 with SMTP id d75a77b69052e-55d76ad3f7amr577889881cf.64.1795956165192;
        Sun, 29 Nov 2026 04:42:45 -0800 (PST)
Received: from [120.7.1.23] (198-84-204-175.cpe.teksavvy.com. [198.84.204.175])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm252020131cf.17.2026.11.29.04.42.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 04:42:44 -0800 (PST)
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
From: Woody Suwalski <terraluna977@gmail.com>
Message-ID: <6d53c85c-480d-7d5e-673d-b66938693f6a@gmail.com>
Date: Sun, 29 Nov 2026 07:43:12 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101
 Firefox/140.0 SeaMonkey/2.53.25
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
>
Built for i386 OK, installed on a 32-bit EeePC, booting fine, no 
problems noticed.

Tested-by: Woody Suwalski <terraluna977@gmail.com>

