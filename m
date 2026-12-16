Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437543;
	b=Nx5AGmvwj8ck+pXXtno5t40+AyL2mz77XKpszLqsY+JOT6+nHlmTEqcnpvPpb4vKQC8T
	 4+P4HiS7/6t0187ohpreEUlIyRfRtBVtlkjPNvA2MsMoScdWL8lJ1QaryPUeIuA0FpaBT
	 XmN1BnFBz+7tKWdXLDNmWiENMOBhx5TA/phLczR7rZSVwhmGnSxXjauoeXTq3wwX87lxm
	 CX5UUtlfGOMlYtz8qE44sfJaAoL6oRBzN6RsNaYE5KKeIMJPSt/ScXkA1n021czt4jRkc
	 uCf1NVUGXnw3KZpVZN5xyQ228HKGgjr/qX9+k6rmpkUSYt+N2eHIXsBROs+/CKHqoCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
	b=3x5RFMhVYXkI5ljuOZH7Caal178gUpJQ1uv00PMhtDSJoUQfwYnEef6VHTNBRMUc2rRH
	 sQ1B+bvTjErM7kyCbGfoEU9zyMxRY3HfUUmKHeyNSaSoVlva0FtjtcjxhEZchvl6065K9
	 p+WfwHfPmAxJKgperAbNfnz452k/+gX9gVA1VLL0uTBCBYbDpn+hmQEU7vQy+TP7Qhu4U
	 Y97LUoosIs9Cr3klQ7ETyWRq9KXB/lWcRN+eU9HTWMokJG5g9ceAhK/KrskNrTp0W8dji
	 Ed0Xih+D5sUX7K91d5q5Z5mI93BPqvl/le4B4Lrm/VP7lfCpWLyW5l/tG8Ri9rE/Eig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYcBPzyY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E76F606A326
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 16:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E76F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AYcBPzyY
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67bee1f693bso1556288d50.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 08:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437542; cv=none;
        d=google.com; s=arc-20260327;
        b=RBXWDzwCdu9gSbYv6IPvL1t2JqsM7bnHVkm8T0vtnOO9mdRoG/AOdm8x+bY5BC5+ya
         F1It+RZxCSpvWM5ot85/3hAq1cMbP/uU64xq4CB4ISWren7begcvm1LhQ/3cAZMEsyfr
         I4Z9h/En6bbeUu+KvVK4TG9PbJomk9iDuwNnLHcYO5Bt+3V108k6YPjpssfofNJZF9xT
         PpHAdRNDVmn2BrbijQqf4d+jpvr5SSXEAp3+QvHCixTalobTUwKERypCY1U9HJEbRZSE
         GhigJ1p8+JYg90EKHqB1BnyssiPx+0CUgmcxBoBrTKwXInNhJUSPDTGeoEAOivpI4M1j
         NQ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        fh=sGRnbceO3+/hWOdor0pccE8Ulw+uH2g+smRZ+iRV/oA=;
        b=nSrroIo4JyTSkIzo73VdWatGQaoKub9wypxK5ILzev64XtS/fZMpxKeq5lsY9ixvTV
         LbXoIM6ykN0+mJ0LBJOUNwbrsbU//g6gHyw+hRchf4tpfIIZA5fIcUVGqTJkKPd4O6lX
         jYYM/UnHxB8/aggRnDhXrxfMAucqagzAjml8DysEQvygrSzweQaqlAx7/0XbtSM5bFlb
         Dtb3P8ZDAlcDuKZF/KzFb4egi0tB5dx6wpcw5bP+kJzk1z9cFPU60ZDZ0X1L9rDc5um5
         Rs0BozPqmljM+Y/2H4cspWX1GGVga5cYpipy6RuKZnjGq/ydqoGWAduiKBYZDZye+yE0
         Rgow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437542; x=1798042342; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        b=AYcBPzyYmvHoCh439R4AyjM7h385l5FbduusYKu/c4DxiLblKOrqnBKIwiqI/k3eTE
         k7Ocniwb/Mj662S4kpCCulq+F9OFZfiy01Zj47+t6CTZa8y4TF+M5xiiyLy+WGTBHZOO
         zA/Mc014S+9cK6NPobib/8AlFMB8sHRzORdIwiFvhEYE4mBa7xAOiB8CLl/Spmk2rfHQ
         c0rJssPtylLqwT2zgtj4WGSbhoTjhJtcyhiHtt2q0HbVDxOmhF5ykidvMNeJK/5p9vii
         IwJhwWU0zItp0fAssffq4/xfKMhzehwqaC/dljbMANY18X7+ofH7koRlZ4BIwECprroY
         P7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437542; x=1798042342;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5YkTvfAhPkkT4xpIzkpY8/b2kbA+h4HN/0DcJy05lU=;
        b=zcgl2b/4nk/vYhg1O1pUxYXOsDxnibaF5jZ6EFqKN1fT3+Dbk0IZOhCuf8T+Q57IVa
         JHd6Q3UR6uTB+L+u6m0gcqGzVv+yD0TpAKEHcl7QYyaR7HyXIUBRSlWVMyYHbl+Jp/CU
         NLR3WU9Gr/87Fs7DlaJQSeZ0mmcDVrP10QnstYt3t52WOcwQxJRapAUYgvnST1rIywEA
         F4sYVL+4N13lS8/5Kdfr3QupmZgekLGNdQ9e3xDJZ4eGqSf1Ei5jlL6Pu6VAvyf8he+/
         17lYwTCblqj4HkFqClSZsnjimbzps6gLXKGaD6KQLuXESyQkOFMr/HJP44EDRBQ3Jbnz
         PqGQ==
X-Forwarded-Encrypted: i=1; AL+hErEfMDeezz40OFuS6NpfRLRNwpKPDNMi8dzgMa2LKVUcgnOp3fAuL6QmqgReWFPCr4mdIBQyuRT/@lists.linux.dev
X-Gm-Message-State: AB4q+uGgZdESp2T8aT39jj91HgxS+Th5Iv94KK5XEFqMY9nVX3pzgnNR
	PdUMNnf3BEnta7g+mMD3upP4FYqVJ0sjWhKALlROhC+DMLtP7VJSiZ7OWgJAFt88sYONeJbkiv8
	FYHJoW9lRdzltwu8bn4Sw34HKQslwYCk=
X-Gm-Gg: AZFdTZfe29gs6UYfqITJcW6CWPPqY40kThu8qmSvDz8gfPqBikKuRBxEL8if2qp/gIt
	GkkEwVJzV/mC6qFUYj664kzmtiJc+jyjXfMLZAyWR0xBSfGMvmyy9b8+i5MgfaIxp/tMAfyT2MM
	inOJ74UGS5SzV+nPSYxF5JHDdNZ3sxbT6tTpR1y1lUD8eMS5hlwHt71iCL9SI7V8OOye+k9DsRL
	rqvH5HxIISEo1S+mb9WkwP5LHn1PCkpq18YUGxQU4GN7rdJOuLMiwlvudXuKseaxg3pWGWHpzcu
	qbUNuqK+RKBg0o4BuW5T5BwKM5j/R/+gVgHws6CYlZRvIOXDYZ074baOLgmjtt4iZ6kanWrHYcg
	3r3Bj+8YjAsClzQ2Zjv4Ot6RIEc0OhO2vg1EaGavujka7YhdH4vf8SalwWUVeMUv+cpJUYD3na4
	QuAMs8DVIwOqrM
X-Received: by 2002:a53:d015:0:b0:680:4e58:eacf with SMTP id
 956f58d0204a3-680a3f4b922mr1196153d50.8.1797437541568; Wed, 16 Dec 2026
 08:12:21 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org> <20261216145410.906987165@linuxfoundation.org>
 <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
In-Reply-To: <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 13:12:10 -0300
X-Gm-Features: Aa3M54pXw_5iPBVrCZb0KsVmE1JkBHVPurzjyRmJwl0AxcZ-zdRnT_sTikxadzY
Message-ID: <CAOusNrPtH0gZNPSfxAMRqHdY5Xdr1fv2NKiHT=VNM_2_8Pw=9w@mail.gmail.com>
Subject: Re: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for
 PDC secondary mode
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Thomas Gleixner <tglx@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Sorry, my mail client dropped the angle brackets. The tag again:

  Tested-by: Gabriel Almada <gabriel.lmd@gmail.com>


On Wed, 16 Dec 2026 at 13:07, Gabriel Almada <gabriel.lmd@gmail.com> wrote:
>
> Hi Greg,
>
> I built 7.3.10-rc1 for arm64 and booted it on a Lenovo IdeaPad Slim 3
> 15Q8X10 (83N3, Snapdragon X X1-26-100).
>
> It boots fine, and the hid-over-i2c interrupt storm that 7.3.6 to
> 7.3.9 have on X1P42100 is gone with "irqchip/qcom-pdc: Add purwa
> compatible for PDC secondary mode". The three interrupt counters
> (touchpad, touchscreen and keyboard) only move when the devices are
> used, there are no "incomplete report" messages after an hour of
> uptime, and the touchpad and keyboard work normally.
>
> Tested-by: Gabriel Almada gabriel.lmd@gmail.com
>
> Thanks
