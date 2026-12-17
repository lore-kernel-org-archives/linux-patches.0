Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514526;
	b=BdhM1KFlZiEsaOCPM3Gr2pJfTSIVXtpswgLlnyNB2K2lkVAbnj6NdNYo5XMeBLejZ8h9
	 UNqSCpCjBT1H7V18y9H/RATrCkHWS0br561XtdOBZxZCzo2UNo3j3gkLTUAw0KGD7Ockg
	 J3SWveK6Ih0kDjE5l5u5VZb4Hr4wlZevFxaZW7WsaN/MSx0ky1XoWJo2MlKxIaEbUPTOg
	 4WlA5k3LUv+zyyuTWMWPvx36jKoKFz0x1XWjbMNFsC2pE2+NBFTG+4CaPjLL5gqONoGlL
	 wR8tlk8LsecAp+G3irsurpHnbGVUym2PAkZOb4bvN3cXqzvQuYNlG9EtE/QEMdr/qHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
	b=Ov8YKb70EGrDEs96UZXU4rd0AA49AVCdbPhba+K8NwGdV7gpkqU2YpYO2IjdZDlwGmMK
	 RXpbF1IzlOnNyCzNdfQayno208EvZI2TFWVMEF9pUGiofJYy77M1i0F22etkvub2ASTNe
	 QVo2gxIPdLl/X+Iil+K2moIYbLOYDrYXoZqGxFRwjB6zp+TMOeG8gUlfXXY/3Umk9nieA
	 RLgiOX+dNBtd5SLGWeGMJdBYyVlMLiBU1MWBy+LKNZ9ceDe6rgnWx9yFJgctpiauemn7/
	 wyjQ60acoll0Sra6R7mRC3SQnv5yMviK9dii38ZcQUveJcHF8xEWdx6UkCsU+iqZCzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IWdxV3aK;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FE7606A323
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 13:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FE7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IWdxV3aK
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7351915e9.3
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 05:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797514524; x=1798119324; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
        b=IWdxV3aKvmIrvIMLcphfpfMPVHqy2REt0G4QyEuvUTyxx4ohD2IRi4hViUnKoYDGuY
         yLxKWtPGdnfRTvFLacqVJLxwJVfSKIDSk42C1VtVkb1W0bbmw5oqcK3P44uifSooSj7h
         cNvbuI5wKFQebewCVbRzsswHR6UrU+NIqMFzfVRlonaYRlapoqLvMZ8/bA2HVB4xXWla
         Ax9IaJ0VwHZKSNREKBv+m9MetOWc/GQ3gpv2En64lNlpWh6sFbHwjdyBUsqc4RkR3fSI
         In6iQe7TiDw5uxkIIjOOd83JECivKT8t82WyrTbFi1ZKBzeYr/jcVFimDTWzM5uT0VTX
         30+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514524; x=1798119324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOHnK6wd/iddCYft+geYdH4xMVThbDsgR4hSr04sxWU=;
        b=XDfQNW1PQp4julIms5apwf8OBey4keSy9qd2oDM2EhDtvYruUyJ1N4lx9hmPSC5v/R
         bKPZqLEMliFSdICL5noMmJzKOZimbc0IP57P9Q++o+6G3nh79RAVztrd3CUsEti6PDqX
         qJUq3GX0wfGW/NGFmpRruiSeVRgWo6UWk2YLQdScimeJ+LiRUH80OHwOduO56rypQsEH
         XOFRg7cJ3v+SlgPx6EYhpW+SycpEBfK0ec4PISGq0uSYK51xycLuqzfmMsqfi1t1kES2
         WuVLgd+z5WXzgMCE5aTfXByLQksqCPo5S7pxmnsL+boQ0cWbWtCMd9u5QFmagGcn0a3q
         KXVA==
X-Gm-Message-State: AB4q+uFKKmCMQKE6ZqvueHs8z6UyCx5gYxFdCm4b8PXYlw+r0uqsVwdL
	+JZr95SpQVyW2E9dzlT8lV9TFi0OOSiENwxwmlJCd7Wk/CFbhJ/Z9WTKU7PaM8bkI4I=
X-Gm-Gg: AZFdTZf9U4gzWBzcuKmxwjyA6Syx0P2BJpOdYIcz1zXzABb/58JBoABzcZfquXUU1ER
	6rvGxpd+imz5JNuoPivSSdzuj/QoyCaVuSO3EWUNEw8VswaTkJFcrqcVZlqzJhkCm52gZDnubSL
	cZjOALUR1NbQh9LC1VSXDNmzAVDE6mwfVL9tAqa4trAGrZbsoJkaDkKGYqJD+Q2/nTku3nIhjZs
	sVwMIjpl2m3z4Xb6Eruhs67O3g66CrsVON+V4dsG8agE7Ce04NekNfVgh4A4wcmFwcq3mz2y7ph
	dLMxHrle5o+bmjDp3/KgB5tMYG28dzSiNn3ydVK4xfh/3i7S79hpqUc/i8m0G0Q8qU1yiJwZ20M
	hGl9KVsXuNnooZ+BHMqyLUQo04Rfy1Wt0PxAlRPxTHe9aI7ba05iWa2fTXZNGVlwV66VjWJpCwy
	0GI9oQkoxOWSXTEDJpLpfyM0X9mJLy/QVEHOT0/sVktGtTJwgXiFujndtSYxngAgk8iakTdFNWY
	3lEktZwUeT8+WSOKdnxP8fLkjWTsiFQ4eg8nrXfuGgzmqI8rF0r5j+PFZkZQS1SjSvzTS6iHM+X
	N2aVJX8ZE0g8NNbKUEbERc+IY13ub8V39uNnftLwL9wppLDRUrZYSAiv9jVJdUyHS/iudi0YXvT
	BuUl+MJd4OfnRZg==
X-Received: by 2002:a05:600d:2:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bda03ae425mr23530135e9.5.1797514524602;
        Thu, 17 Dec 2026 05:35:24 -0800 (PST)
Received: from ?IPV6:2001:a61:1301:8601:edf:a5a8:4ab5:4e5c? ([2001:a61:1301:8601:edf:a5a8:4ab5:4e5c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm168064715e9.6.2026.12.17.05.35.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:35:24 -0800 (PST)
Message-ID: <d9cdaded-8dc3-4888-9cfd-0d665232aacc@suse.com>
Date: Thu, 17 Dec 2026 14:35:23 +0100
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
Subject: Re: [PATCH 6.18 944/986] xhci: use BIT macro
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Mathias Nyman <mathias.nyman@linux.intel.com>,
 Sasha Levin <sashal@kernel.org>
References: <20261216145329.350441726@linuxfoundation.org>
 <20261216145351.610350108@linuxfoundation.org>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261216145351.610350108@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16.12.26 15:53, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Oliver Neukum <oneukum@suse.com>
> 
> [ Upstream commit abe93f27cdd7838007703ff02d0c5f7fc0e5d7f6 ]
> 
> We have the macro. Use it.
This is a cleanup, not a fix.

	Regards
		Oliver

