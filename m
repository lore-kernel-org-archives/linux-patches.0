Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443211;
	b=2e1e6f1PeClmHgbARKYtra6u3tVIBWZfwP+cXcgwt1dIrfdAqr0b2fQq+Ea+wCmugcrb
	 CPX661RLqiBXLSmN0AJHIzOedpTa/5p2XNM+f0I6RpdTUk+yoabSgMAZMQO3O/fjNYfT/
	 IDIzVAioh6l+5yxhKVTNi3Ss4wnEuA2rcdHBSrcT1NAV1q4iPbjpHzt92aKGpsX3CCzfw
	 kF2Oq2FfK95qPk5f+yHZQM29QCdZZKH+ZGJelFd2Vq3Ngyyj+9HgDyFx7Lerzyz12+wQk
	 KC26FKPN2jidfM3uQRqcKu94MlaoDjvK5lBzxG9kwrpVlFG0z2bY78lunGTpvEbDO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
	b=dpYDD+Fpeu/aszgTiVCY3V4YGnmmZ5dKC6jHpaQJoQW0NVRJHtMqEQEMb+SAtADJH9HF
	 DJXVDEaprSsQ0TsOx0Ri48/8AwfL0PhtROTwBORB6YwTmq8vfn768UxrJMDgdQtTDbb8V
	 yLxPqjFwnH7kD1J87TdOvN3znT+igU9nL2gQXvcgz7bb3kHVQdZgihguo58whDLMDirJ0
	 xIb7JqOT0YIM6QFXoNvbS34F8G4wRVcnX/F5A/aMGC4SUvjk0NVc5jDlZ0/LFL8SjeTGj
	 rIM4gEwtGjLGIAIG3+CCIbl2cw/NAloYoCGAJWGym0MFEDSY8yqYV7oZgCKSQru99sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guTXYKVC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3528D606A685
	for <patches@lists.linux.dev>; Mon, 28 Dec 2026 07:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3528D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guTXYKVC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f16f23042fso68256f8f.0
        for <patches@lists.linux.dev>; Sun, 27 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443209; x=1799048009; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=guTXYKVCqv8amUwQN8crsLHbHBnFemVpYgWnZSa6LH2NAwoQxzCC6SlpoFvnWiRbpp
         uhxC+JTw4NIKmeQI2eqWmfHVrZ4pvpqGxXR7VazJmm7JYmblZB4B8zYvXALdBvZCDyBP
         263irPLURgMUkSbgORtKgAQwYimfx/oIsai1N+fdT0h1t3uDSnZBI5wFsnzhGRz58Z8e
         4aT6LYxc9ilj0C6JfUj3U0HGY1/c0lprlfW1kYaziezn+XJH6Pi5XRlRhaMIymWdll6V
         hHa/xugCVSkF0O1tpixjeUWbeVaDNFhkiz2MG4airNcZcEIJDj/x35eXpMZfneTZsJcl
         d8gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443209; x=1799048009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=v2hrXO1/Oom755SSNd2pyUqxDW2AdeeDkaMEcGoFcrFylDKxXfZ4VUm8ZmVibSyz3V
         tqZVsP953Lw7DbRW/Oq/HbDP+GOP2BuKcRK+EC1m4T1xI9SI1ffcofRKhYM41wgQA0PK
         DGF9Qv1EDWlZkV7lWBcYAKRHG2UDOnTva+l53BSy5PGgM7ycqoC2HCoJmTxaIOpWgxNx
         O5pRbhRYowg2HhofX9Duskw2Dn2celIoioLnAVAhpS369pTmXbhUlMp5hmvHMbilcRUM
         8Hga4Lwxlvb5ISu/5oASj/3U7R3V7JvnGKj0ByPhTmI2M2EbCGlrtz0oZJ1Hw2gZVrqY
         5Jqg==
X-Forwarded-Encrypted: i=1; AL+hErGMldvwZqG3HMXiWfGOc7TyjEnQBaaRp9ZlaXVoAe8SBPXGDIDkgUULi8pfLEFrV2RbGnxWdoXt@lists.linux.dev
X-Gm-Message-State: AB4q+uFN09BD91oqUYoFDsfGA6EmFDwp9M1ey7LqJYFTzwPtda/tHZWY
	CJqu1u2mcjtycy6e9IE/mOXtgxXWc0FtXEmFWZDOq/Ti60PpEnXYdpiU
X-Gm-Gg: AZFdTZcICm6i/y2G0iDl+DofJ57/9a+mZ1s4UihQTSLThr7WSXfj1shJE4gEpw2Z6V6
	YdGWTZxBU4SHHwryukFxC+PfPjd+AHozdamRXkY6+6IeGd2ZPbMOs09XwT+tZWEnO+YmAkH58Hx
	InXaiYsiMfxOC1a09SZohLUqpltMC2WBCr5MWvMLWrzeEp8OSeSPUIfnIZX/3sZzQz+PdbTzYme
	IfjH2ebvA0DBfK68azNjrh7TCnGeKflWrFYVuubmbTGZRNwyT6fkEG1MQR0UXP2rzdFepI3fSyi
	p/XNQPOWc3mGKSADmEwna7MWdSa1mmv2W5HTzsslr3GWH7SvPzsRKjAtN6jmcBHavFt3l5kH+By
	Y1i/RIPOnL2K1VTlnCUY0Ym21xV1se3ntNqCDHYE4GdbhWpCYfV/+BC75jovbk5zUehRvDbN3Zy
	ZhgwqdyvxZr1Wegpt8Ooc8hvRTHm5HnrgvTDb7/hQk9cenodbkAZMhELDn2TK7pFVOZfx9tU8yB
	lcv6MzJc+JwFjBPqQlhD5L3jV/FY0rc1ZiKJjZZxKiX4aLyEMNErZWBPZpxjfczlOAWLJV5Ojas
	7eEl3SW8ze3WsDE3qz81T5N7HvhmJyGt5r9KtIfYOc8qvVeDrYsDJCRWiDADYyBc+4lCJf2Mu0J
	vXG0ZDCUZuD6t+504BvOb0/mx6QWqYhK9UaLTb+3KwITqBafYH+AnknBfdJo2HY9Oq9G5d+kuBN
	VfJSMvdD13g/jwZbfgmxiwLZ++ve+RVwQ0TkI52L6Fecl3BJxj4RubiyGB8/ec/IVcVAQgxVd2K
	JCzfKVClJ3cTDJ5rwXFqiE=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr31730108f8f.32.1798443209388;
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm36545219f8f.32.2026.12.27.23.33.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 28 Dec 2026 08:33:27 +0100
Message-ID: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221171316.1184659-170-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-170-sashal@kernel.org>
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

On Mon, Dec 21, 2026 at 11:51:25AM -0500, Sasha Levin wrote:
> [ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

Hi Sasha,

could you please queue these five commits for 6.6 and newer, in this
order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

a2710072ddec ("bpf, mips: Factor out div/mod emission helpers")
668508db5ecb ("MIPS: uasm: Add signed div/mod and sign-extension emitters")
47c26a8570d1 ("bpf, mips: Add support for BPF_SDIV and BPF_SMOD")
86187bd3cd5a ("bpf, mips: Factor register moves into helpers")
07ebb8c386d3 ("bpf, mips: Add support for BPF_MOVSX in the JITs")

The MIPS JIT silently emits unsigned operations for SDIV/SMOD and
plain moves for MOVSX, producing wrong results.

All seven patches apply cleanly to 6.6.166, 6.12.123, 6.18.71 and 7.3.11.

I ran test_bpf with the JIT enabled on 6.6.159, 6.12.122, 6.18.68 and
7.3.10 in QEMU (Malta, 32-bit BE and 64-bit LE). Without these five
commits, 11 to 19 tests returned wrong results. With all seven, none did.

On 6.6, I used lib/test_bpf.c from 6.12 with the missing macros added.
Three MEMSX tests still fail due to the lack of interpreter fallback
for unsupported instructions on 6.6.

Thanks,
Josef
