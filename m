Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403776;
	b=5ZEse/PuI9beklbySufP/HR7s2pH7fNVkyyD+jqunG/OIUCvMKGlyiURgcM9ixexcbmL
	 oVQ7QhSFGLxoKSWoPWw/aizTxRTfIINKCyGCz43qbiK0sp8yNqV9Ww6SLlU1ZLUy2HaE+
	 ZIjgl5dgooAiXLrlobEhyF3uUxWF7hT1W78Xz+WV1rWBWwjwhGaBmoNO9VuO7PTaEio35
	 bFhamlMHZJAG2bswHvAb5zNOCvipAw5zw5WszxXkqHJ0oZ5gMD6xxvRw79OAKjvgRT/fi
	 GuRjFdxcHTjBS9uGH6xdF43hvzPVa2mal2qU8nrSnb3bQi5s6OHcyc+Ongw2Hr4ebJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
	b=0FXWYpRpTzVzlSbtyVeOSJTeP2p8Taq+zweNFOaPoZX82IYHvV0wbL/j3Aq01Ncg02K7
	 qPxfM10klspEkWeuFZ26l7q5a8TDntGL1pfPe8JXLftyC1Nk3qGg3FFoC9G8BNlSV7vMN
	 tt+5YC31Aapy9zvARYK284dyiYdL6QFiFkFqx00SjmZmYckdyufAzK6VqrF1FCpzwZ8bt
	 GUQcKKJVTqOUi8YiGs+rv+LwdW4TNhPBM59HGA7T3QQ62KYUT+tL2aNDyEuCYCAle0dxJ
	 EVno3QnrHnST3fc0KC8SAM0IM2B+li9o1TTjNC/z+PFg7VSUUvlv9yh5xyEi1NKzytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="LeBvBr/9";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E672606A336
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E672606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=LeBvBr/9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso10835085e9.1
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796403775; x=1797008575; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=LeBvBr/9sEnlhjAoVPVBQWqU8Z1BXGxX1c0ij3FyRsFvAzu9Hy0eDUoy+SQTZPSOd1
         vSVTjNqa1nZQvi87uPpdN8Vzg3En2iFPjUzdTX2e+6LicQxim6LlInv3L4uq9l5YWjxI
         7s2/fDPC+SoxZr/XQculw3oLf/EEMwBVwzS8pzoddLD1uTUkpia647jmrcbKnV8eadCZ
         FbEImB9XAawoHSpeyEcT3XtnOSNwNkZsINQ76oBwv/QzXw0Z4R4DLROxQFb5CQDFUsMn
         se51lPBKM4KyISobY9ccV/xdscxg3Zji/8qVNoq6+mOtpboo99SGIfHAZcTnBwbbbDbL
         mWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403775; x=1797008575;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=kplIM4Y/8SeREQbz3IVPzSuPSrfcki75mUC84x9vfqmCUKnKNdv42TiCFyGM9NPbz7
         zg4naHQQcE4yZGaymlTGbDhWoNglero7K0htAw5ybDF0aayF/+HhFf+dxa1IkVnqFqBV
         bR6CbsIx4AaaqzPwrc7SxVYSGRM6DVBLMQcDUT67kuApyC6mKNrg4EdvmXly9W2vw2ew
         wBF9STpFD62+xjdMrxPjpYzHsLfmFdtfhwx4zsGyoLp7L5WzxAlKTylrW6wMUktOy8a1
         L+/UQAc+00bFD/gJgXLLkHFlBzpp33jnFhxE4nR7n43JOQ9SywP5Ii9UoS19fPvfWxAZ
         kirw==
X-Gm-Message-State: APuU4Z/xI6TL/kwZl91TNlOkOU6F99/EPnMOBweWeGdHgEZ2o1T/80pJ
	SC8jKYx7A1EZ1kVfMP7chsVW23LVypewvrCyqPCWgFxXp+fzvhMAc5k=
X-Gm-Gg: AZFdTZdlQHLdqh+iMCb9P7RvHjp1U9OTv2HxA5+ovJPxXdEwAZu/pRp+CgEYMQ9q1tz
	B3XhChwiD+Q/ozmXzm4/wBL/UpEleWSFeJ9ewur0J48BA6A+iioeF3QNZrnoYulKK1OlVbdzS7A
	zD3fdRzyfpfKCKMt2LNommXQKNttm0GANm2Spy7cyK8ba23gt9FPG5dSHZ9VQ+y73KM0yzPxnpE
	t6wzxzH9yO/SNPyVN1KZRqZZHNKBIRJ9wVdLPypeEtoHOECyfmX1RyvnLKWoiWZeaR/52dh+j8g
	LwfYser5N9UW1Ct3vd7SiTTlIHVzpOJw0lZ34WUNFpPkI/DdEeRZXvo7PnVHqxkS7nJvicD/Kkm
	XB+y/4zBErqO85DdPoDF2l62SHMfbtMy7EChnEkoK2lh0SyYdXAz6cm11iZax9G4rRoEF6y0vnK
	s9nJNr1h3Ir+Iows0cPC5HebaDrZxTXu/2txqZYux4g0c9Y/Cd5A6A5zn1s/jozYu5jilhuMODE
	Wj4Cuo3DA3HFYQ5mxC/x4FiQsK3R2G44hTMVtymUlNQhPAmGa4uT4IS1wd545I+D7svUu23oEbe
	QeFU3YxqkI1JLoe8zxedv/KS2QIeyzryskd3WbwS3kViqFTb5icYFH718W1lWAUws0uZITkH+Q8
	Hvd4=
X-Received: by 2002:a05:600c:3acd:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bbeb8cafadmr49821115e9.15.1796403774221;
        Fri, 04 Dec 2026 09:02:54 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm45586265e9.0.2026.12.04.09.02.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:02:53 -0800 (PST)
Message-ID: <b67094eb-ef2f-43ea-87ca-ff7984ea001c@googlemail.com>
Date: Fri, 4 Dec 2026 18:02:53 +0100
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 11:00 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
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
