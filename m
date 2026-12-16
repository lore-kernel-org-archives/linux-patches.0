Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445727;
	b=I0KrVVW7BmEeSb9AS3HXx1AtaeYtAAA+kCFcwpCHkx1CgWnibHQv+6FpV13NTyiysqiE
	 OChNBzbZ8CamEBPUSQZa4jsuQCysjHNK0DHEmHH5hSjP01XtoGoHsaKZnglB0OjJBFgOJ
	 v8h3qM3Cmhf0zvl/97MQApQps2Uzn7/PIdeWlLoMeTmlyeilMkK91+Su1IT8EjM6o/rXE
	 IHH0RAJRwCirzi9RcKlSzVwLjV+sipKqLYp0gRSDT1zjFNyQElytMmus6fvqvlGG/J3Ux
	 ycW08W25tt6cD09El7EycEAY2r1VsvUeIRSOnv+8Lr4zfVy9QP5F2d8aO737vQjnnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
	b=Unu9gGVB8ZRzEzbkQ9Q/mNnZfiEwAa6ZMA+m/ZeEfaDRxgRs4urSG55uAncZI3A/cSMT
	 IIL0qZptjL6FJyuVi4hzHfDRYH31/vnk9VC48xpxgc72fYV1dgS65cGeyMLh3yyjPIqOQ
	 4mGA0mP2tubJZJLho89TSx6ve+FPnK4eBrLaD2pVzkf4PGvdzs6SYK+U2Iecb8Ih9DS9K
	 cWllaCyMMBHmBOdnQ0AVQw2yq6Ag2Fjlu9NPRTPia09M6Fb23xfK0XXs3Tn5xSVvuomSu
	 uq35M8dApVnG2Ijle0blmJAV2bK3z1094Dx/4qU2EvnEMBp9ecVsFrh9xn4byPR+1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkAQrv2X;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CB1606A322
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 18:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CB1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkAQrv2X
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2980477c88.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 10:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445726; x=1798050526; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=ZkAQrv2XYQHg1T9XZH/pDQ9IA4DwYpF0NwCwhUJ+9fmN2c7t5r8Xg2uXyQy8eGH5N0
         CUlR/6yq9QrMYolUaplj4p57Dk+V0HGQ5t94DT1NPn3DPtyFstmVEp0/vSrOX6tdEgco
         7Mm6a377MZa9IgKP2v4/mJZSIJm5ECy0laNA1XhOlm+U7YFg5dywm5hirLAn8sHlUbGA
         sSKFzZrmcrs/iIJcKL74rRuJx/vGcMj7CMpxATuOvOtHmHmlEuGo3+Q8hDtWGfoRCKYg
         8F/K6zjgoQS5tRRVgBaBUpmkV1CVjz2ZMa+YyXZ6ND2HPL5uOCZ0xFoZhqqte9xze/Gi
         ZXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445726; x=1798050526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=l9l2+2+lsjC+XAvA9c4yG7tHup4iHt58IBK+V5SXDfv1eBoZafNAmn/a1pWNHVrm9/
         G7yikdvf06fcldxnnDyNhKd95v2vuHSfidFT1cyJbiOFUxRcSocfCsJgPftZDw1mYHA+
         y9GoNCbqx0JIlOrNBSjCBQ/0NdQMDlbWggrsJYPqY2glFX3ajHjuvTsXHv50ruzPHEnp
         ouW/O4rhzKdjbsOGUvnMsy2QMW0YwPBoYqjrpZ4t/RrLBzJew7Nyh8H1Up8ZO5JsVsVM
         vXvWr7rfHQmQiSG8p0hDzRm2A0HWlSLrm1Z7NsxyaqQHB/aeC1ZmaWqK4MbuX20mLuue
         5Uzw==
X-Gm-Message-State: AB4q+uFdZEhlhari/8fRCQt4+BQPssnNJG5KbkcTqbrR8inxPgS3IeYB
	AEvp8wPCWaDn6FXDQNhaP8bRPCYVFyoYPYTbeVunpvIk1z8ZbrrgnKXM
X-Gm-Gg: AZFdTZdKp6WljGWK8HKvREOuniX+F99EBd7V6KAvmsZRsOkiNpFHlXuWJiqEKCjOa8c
	ILB9eP8Uu7GRvRAvvD6vXoTj//Wsrrq3YjOkV7bm7vSTitkWhMpk40Qvt6mLWQuS2kjlIYxj0du
	avTcr96aEQ86Nsg9LK53ivtOd882HD/ZZ1dnz2hEzEAOUxKFpcw93tX8EikPqf8ehr47Mvg2d9R
	6jCh7xRtcsdNF9jLDuXD0sgd5NwGWWHlJwKjuAXabdE0MwssELDPUFlmXoRNd7hlPXtDvTdQMM+
	UG6mm3a5khas7j5DejQP/3X/3PCk9eiRNb4eg2o4DBEMrCDFTHWUjfAfebTlvlRmqFFASXgR8mK
	4VTK8h6UEU8V/E64+w6Vf0aKekTI7Zx2Mjwqkg5h31oIN6ru0XD2dBQaFGH6yYFX6KMzVAFKwv0
	hS67A3zx3Xx3FysH1A/hHn6/UaTva71aRy9vpLzI3CKeM8T6ledZL4H+uCH3mWGEjfVDBQ7H1kx
	u3A+BUUwQBwSDLvUTStYtkLiTTa/Nn2W/bxtPcCZ/2DkN/gQxddtVq8f98bfmWpcq/jRwQVAbBl
	qIKlouhNhOSmH9vQgjA70mwmVLevD6kDAa5cZsWnUINOvU+ewv4isKSadWKwWR3Pe14c/Mq66aH
	3vgJysID5Wu0ly86rX23JaGS51M4=
X-Received: by 2002:a05:7023:e55:20b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bb4ee39974mr105856c88.21.1797445725569;
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Received: from [10.1.10.3] ([181.103.2.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm12286152c88.5.2026.12.16.10.28.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Message-ID: <c21c9a72-0bbb-4957-89c7-68675cd56153@gmail.com>
Date: Wed, 16 Dec 2026 15:28:35 -0300
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Gabriel Almada <gabriel.lmd@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg,

I booted 7.3.10-rc1 on a Lenovo IdeaPad Slim 3 15Q8X10 (Snapdragon X
X1-26-100, arm64). The build carries one out-of-tree patch that only
adds this laptop to the qcom_scm QSEECOM allowlist. It boots fine and
the hid-over-i2c interrupt storm I had on 7.3.8 is gone.

Sorry for answering patch 1119/1124 earlier instead of this thread.

Tested-by: Gabriel Almada <gabriel.lmd@gmail.com>

Thanks

