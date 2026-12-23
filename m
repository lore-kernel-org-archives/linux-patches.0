Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798056934;
	b=GWcnVsygDezQa5zNVuh/Ef8TZg37jj6SU1Z/Udsk4yLE2Cusr5YZ2++EthiQXdt+kNPI
	 z3t++BnKCERJZdY1Ugqn1UNkoWp2BePHWYPoptgqgASKmrbKoAl+Vos5jOfjhapY2Buz5
	 PWLP5kjbRyzhU085QjaBGxSx2aCA7wdsIgxNsNQxOy0G2NTuaDKFhUR+0uqYUTuHGQOhS
	 f7O7AqcZHp3l93VUkuQmkW0+1jaX3ilZpL7lceGjCOc/3ke4xS9n03ZgyQIShjSLunm55
	 7jMS0gxAZ8K9kkyb/d+AfVsXRLA6cEPk1A8nmOU3rJJZ5mRwX6nepZL+RaC04E8SCTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
	b=EnDYSd4xHJ8YTv43yCjcSP+esGhTio+7lvUatp67dd9lhBcUW5DsGgsmFAxgOdcttedl
	 /AhMob0J7jxoofGz3sPJS8wbM3W6Nq0cjQ5xH4qM1awO8rVBo9eYciU4rQnSzrUpXFjut
	 yGLDsMLdxbDqNMdAEFNlOFz6R6YOueMaVCvZlwU3kFstG5QxIjYUCyGoxt/WZVjwKSy/R
	 1cIYRE4DomjErdLCGTw7fR3jPCdFqoG6/jVWMalpcyc5mTXOdN5sl48+L6NM/qpsE0NW5
	 RkJfvy0D5JG2ro5Omx1idwRU/hZszAfwv2CdyuYU6bBkNWsOBj5Ku2/9Q1eUNzBBAwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gn8x54sa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39AA606A333
	for <patches@lists.linux.dev>; Wed, 23 Dec 2026 20:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gn8x54sa
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2898534a12.1
        for <patches@lists.linux.dev>; Wed, 23 Dec 2026 12:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798056932; cv=none;
        d=google.com; s=arc-20260327;
        b=JMrdRb3umIif3GSFU+2l32APdj4LGKZOIPFJS2t1gzQNlxBe3OVsL26FsxRomwS3C5
         6kuAynyeGmHNQh1DFAuKTF1OrRp6v37PXguO4O+pO+FLekuNF2lY0aXH7cwu4L9amWhL
         dZZk8Vdce8DCkDxkqeYI8US1TefqjloKMBo0ePJ3yNwaI3MuKRsjw7i+NVOn8tdl+1Ij
         4y9S0Gj5ulhxLPGWpKB7qXpD0m6eia7Q7DIqJjENPwWDDiyxYiUP9louyrz6woLGH45O
         DkdExxiHfloyKto9Srom0tE8X3irRiXbF75kuwdxDCw5T0fQxKxPQm2f9E5Ud8t789Bj
         7WOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        fh=frvSz+xruTFuDYAZGHk3YtiPcU/DcxpYed3uH0L9d/E=;
        b=QAAT5JMSQDmup9QQKO0QiatD2zBRPf4L17pktMmhnvYaEZan3KXHF5GcfelYkS35+v
         efSkEIe5BSq/XBm3n2XGNbxzMhLnuOy+156sD7FL1E01uyrSphNXiNgAxfBVrSj5/vk8
         VaGt8PPXG9WWEnjx6x01/A3GrslKzpMfWaUk9GacsQScmYkC19DFgoPftKzhz3rsniYO
         CpLUwRd0x8EEfhIXqN7o/XERCVkoVJKK4B95nF0gb7oMw5OwqlTLtNDyh03ndwXWKycy
         Qq9s1rGgnaO5cjttg6RUIXFYZx75W17qSDqXaDj7VTtiZWbOctL8H//U/zJ0I5OZiKOg
         Kisg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056932; x=1798661732; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=Gn8x54sah9zEGnQ++S+NyDgAqrQER4FiIQdAnTFEWd4fp49rDOmlvR2z5Zj5WvpuzP
         55Z9m8t8s5c2TOYcNMXvPtxD6DIjIXtnGEGmGOjO2Z2pwLrNQ2WLb/LSwcLxGO1dP6C8
         dBm3oZabJ7wag+gYxK8Oi9c+feWcuOcUeInL3xERCJ7C91ppgM5gh3Dx6R74yNlAj7AF
         Uv24obpDj/tcnVtlkwRoEY3cm/tZ4d3BjeV27VBOPAUc2qwdYnq1pcGERSq9Md9xu3zI
         HOm+aHTJOcWl63qmpOK8cmxVbTC17EKQ0eJIRJ/3VypF4X8HMxiVFWjwMitRu4AHdX8T
         glHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056932; x=1798661732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=qgYR2qrvqvKS9XQ2EHM/c3cK7xm48HS/7v5tLTjqRG1J3ciAg0/wwBt1u1YditDQst
         8kMGo560Cu3hHBrSkrif3FJTaQUSZvx12lY9ZDEZvyuPNavgTlUUJFKNIie5uxp67SGM
         R+nZsylCb5EXGZ2pfgP0EWvofZhFDk5La6m6NmRKrC7bz6VU+eaT36lc1U9/nIH0btpI
         0WfwrFFRWKHzwHXfy91SMpJAMrPmr19scUiGoscYO4gZppt/92m1EtU+45u918Klsn/z
         4xqryCwUYy4EBWv/I5OtP7xWxxQG/4E15efhuUYdJHUN46OmiTWt1HlD7CmRXz7yXqZD
         AMBQ==
X-Gm-Message-State: AB4q+uEfU+akW89/X/yJsi6iYXsgBkCp1hHpyG1lgxEtQkQmQvOS3Bzl
	7hvPoi3orfcIMSnn65PqqtKpqWbBR27qv0ISJ8BpkdbUeRHH/2nO8mQwdr4gCl+B+KxkvayHTnM
	42g3ZQvQdOT3v1YZ+qETwkC9NqpCl+ag=
X-Gm-Gg: AZFdTZcg9/0BSZ2sg1yiYMt/A704ErKbdcOywYw/jztR7nQ7W7rIHXSN2M7nB8xbTTl
	BLoJTmLhN+/ye3N8DhACB+hgy3E4dkcDwWaKsIBw2jcW2LXOWoQxpcKbUrVwwOH3m7C+7lm+fcm
	D842nHNFAmMSAlXIwiAJR7A5iIWcducPkKrNGNlRIxPoWZwLH3GmMdZMTNcotlVnLYxLKMuBNXv
	VYfDbpVhE6Z3k7PJVM2FhLUu+BZqII1bjoj8A7oaZYyBYntObeR07qL5Xu20lWMXxfvYWUIlzH7
	XT/5O5+pY7dkmbPxlnh1LNeSq8umgL+ixO11nv5rjWiY7p94HIEz2GGvIv8BMiDb6XmbRYxqjN/
	0QdiMsY3bHzg7ZQt7fasaxpL/1IW2F7pEooCcTRpuW6OdccvaoEFiILy6
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6d2ff300e76mr3992155a12.8.1798056932171; Wed, 23 Dec 2026
 12:15:32 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-200-sashal@kernel.org>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 23 Dec 2026 22:15:20 +0200
X-Gm-Features: Aa3M54qvPKWQeFpYwbsH7qeVah7GN-0-sLXuUiLVbYnDsLlOKLH4G50mmwj7HCo
Message-ID: <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on
 HP 250 G6
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Zhang Heng <zhangheng@kylinos.cn>, Takashi Iwai <tiwai@suse.de>, perex@perex.cz, tiwai@suse.com, 
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 11:51:55AM -0500, Sasha Levin wrote:
> Hardware testing of the chained form and the physical LED outcome
> remain unverified.

I tested both forms on the affected HP 250 G6 (103c:832e), 7.4-rc5:

1) Upstream commit as is (no chain):
   - speakers: fixed, coefficients applied as expected;
   - mute LED: broken. The fixup is now picked by PCI SSID, so
     ALC269_FIXUP_HP_MUTE_LED_MIC1 is not applied and the hda::mute
     LED device is not created.

2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
   - speakers: fixed, same coefficients;
   - mute LED: works again, follows Master mute and zero volume.

For reference, on 7.3.7 without the patch the LED works via the pin
match (ALC269_FIXUP_HP_MUTE_LED_MIC1).

So please take the chained version for stable:

Tested-by: Shredrum <alex0plays007@gmail.com>

Mainline (7.4) has the unchained version and needs the same chain as
a follow-up fix.

Zhang Heng, Takashi: should I send the follow-up patch for mainline,
or would you prefer to take care of it?
