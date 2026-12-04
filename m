Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399814;
	b=FMvZby8PUk/3bC/9ppM84KZjD3xML/MmYL9T3qEJWswHmpGcGpIW5jLnmmWxvAkdbqIu
	 xjbs/kHzFu/j5h0BbFOvmx43XfCPxcn04fBbyp/JLXlHJT0pUxMeZgt9krEF1IP33Xo43
	 ZEqDMhT3lYKgKGz5qz1rvPWY3Y9Ct816BnDetCIJXZMIUDW79HTeJ2OXfYEIIJaLq2PJC
	 LF4wl04w9Wl0+yuiUg1ljlDDXbJODkmovrDt5U2qGyD9Ll0baR9EKIBO5cDs2tXczijtl
	 BGrA8gRIkQhHFV7IZLDts88cYmPlioWQpJlMLPTHxwsLZV658AftOmfujvqzaPuBb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
	b=uDVxZu1gfaZS0KqTAq4Ho5TuxOINF7tyGM9+EwM011jsEM2HeJa2ea1W+wgRw4TwUxKS
	 5lshm+sjKnpNitYhSVmwhgxaZizxV1RbkruHeSWPhZQec6ra5X9vUv24YG3KhoAJEH6Yd
	 Tqd/gzJ+JAf34c5gHn3HB96dYU70rVachWqDhL+kgyZVqV1L4FI28ghxbJaMVlJ5a9y1i
	 xQRJ9grySpoCF3iDuR7NoJFs4yfcbqzPNqZ7VkJYssOuVxl1LxUl/hQ2JE4kzZ84+8wht
	 I+MYrg+uf/U4RKP42f2ZkVoCBocdzy+15Sh8CxRkN/lR0E7AGa0Yse5X07cfRr1BURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yD6gaT2d;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F385606A32C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 15:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F385606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yD6gaT2d
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so745289f8f.2
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 07:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399812; x=1797004612; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
        b=yD6gaT2dEYjm2K3jb1/o5w2DIPI1q2dJ3JWegFtab2PpRIZTlNyv8QPkWIMC82443I
         nmPrKS2CKEfinsAjpaNVBQIQM/b95MMzXmRNls5/D+jeFfln2VqTLWwgoPPKl6OmsKwn
         Of8NUZxawTHnzVKRQRo0BABJ61aJgereLN3LlMqWrurkzlf+5bH5av5JMSwVlLKwyUqu
         0ToKmyPfM8mPqgw68xYu7UhytELz03CrXydrKLZONY7qAbLFbW3KUmVIrIjuVEO+Yafs
         YpER2kxn/YNL9zPFe26y31oO74TXI99MbQoRiNDqpvEwdBzu4e4NbLxFFbMfyd5T9KSd
         6BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399812; x=1797004612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
        b=1Ul4p+8vS9Btukv7XHnadb6QpZcYzjv8vC3IB+LjjNxEY5JfGNj9s2sK3T09qrVpnU
         5vA2QvX7CtemGwmRIfpMFnwcQQVXRcmPMSDtQQ+L0TYBDkd97OkBIlWBxeMmvm9bRsCB
         oTLc6txmaoqG6bEuZYpjH6fav68yO61We2gsJjc1aY14xiCeijDl2v1Iw0ZokGtAcwdg
         fr3z3nO/ZG7OVpHGEiqGXIxgD0Bjxjol9FkZFeCUMjyMPQG1caahuU8a1ljd6KN3L9Ib
         NPrjDvd6Yl+fjBTA4ozb9IVL1z/gxButWaTiriYQhwPFUpWeiXqOZuXo1a2ok95Y9csT
         LEVg==
X-Forwarded-Encrypted: i=1; AL+hErF+5xkbwv0ioyhKyFg+QW7CFNP0CQoZ8zW4TkRDkCQEZknGYOzgErL5f/IemRbhhmmwF53GHv8I@lists.linux.dev
X-Gm-Message-State: APuU4Z8rkCTWdydFEKI0GEJbD90bqgN0JyxESWJmJYiXBgUItcMb5jgp
	3odVtYGutdxxXyzVfECFRvyUUL+9b4WWkO0oB9HO1PnNp+fv2Dq7peo7NO3puzx6
X-Gm-Gg: AZFdTZd/Ge4iDtkMJf5MhHuogUhGMLFTWrJGYKWcdIxr2yjqECTDhAb9QNVP0JmM0tc
	WVAgebAUoOaRAJIRbRIYaTRssSo4vVFGuVgPnLlCrRCgG4uZ4R7uy6gQkjnY/YcqncS5f9b0D76
	gZq8Xt0L/7QaTkFLI8IAK66C/jVbHj72DqUO7Pxorpv2O9l7Zal6PelTIf7nT50R4ajZBnERw2x
	b+k+RoyYg481IGNQvg266XZhfy5Zh/VR8Y/IH714BbIwEz5F7ROO29t646jFKa7rom5JCcGD6iN
	QZ1j/pm+GCDMSR+Hd/Wg9918EmJJXM8FDjjxPL5NYqAwdH6YVN1wz0rCdBx4pBlO1Swf2Tu+s8q
	nKzmtLImMhp3umSYNSIaFyO+cCasTtmA1UwDrkfGHMcBUjvfB9edrxg0oqMb5LQtWu+jjIPgnVJ
	qwnfRZOXNn6XAhCoPDy8Lz1AQxQNrUcMXLYBgSowu37n5W2RRzjw200pcK5mprHFfRdLagCvEfS
	a609LUOYGEG41YzbM1tmbBRsFRtr2WEjfwDQ2G8va0/05GqHSGZu4a+g1INAFhoL5xbgd4ZUFvU
	7WNZ78qR9uOL1rSqr3vYc+tt1P9dTlQ=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr45267355e9.14.1796399812410;
        Fri, 04 Dec 2026 07:56:52 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm39621055e9.4.2026.12.04.07.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:56:52 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	patches@lists.linux.dev,
	linux@roeck-us.net,
	ricardo.neri-calderon@linux.intel.com,
	sashal@kernel.org
Subject: Re: [PATCH 6.6 0287/1167] hwmon: (coretemp) Return -ENODATA for invalid temperature readings
Date: Fri,  4 Dec 2026 18:56:33 +0300
Message-ID: <20261204155635.67418-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100709.518512509@linuxfoundation.org>
References: <20261204100709.518512509@linuxfoundation.org>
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

On Fri, Dec 04, 2026 at 06:55:14PM +0900, Greg Kroah-Hartman wrote:
> [ sashal: Kept this tree's existing msr/jiffies code (rdmsr_on_cpu with eax, get_jiffies_64, 0x7f mask, core_data lookup) and applied the valid-bit and -ENODATA changes on top, plus a doc context adjustment. ]

I compared this with upstream f63aaa529cbc and with coretemp.c in
linux-6.6.y. The valid-bit check and the -ENODATA return match upstream.
init_temp_data() sets last_updated so that the first read always reads
the MSR, so the zeroed temp_valid is never returned. show_temp() is the
only reader of tdata->temp.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
