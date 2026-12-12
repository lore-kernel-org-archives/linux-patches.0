Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085171;
	b=LjqdHswLIz2xED0tbItQmxU0Oy6vZ3R5Z982KpofQi4LdxApWYLawAKKc3PmomsujO1w
	 Z/W5rHIP7laKSJpMS1kQ1wVSmO80/lURU+6uYyU1+bwVDSYfyYwsPRwRYnAgU03xaD9Lb
	 zDSzA63tPbl7vFBTHbkMqo1opOIKgW/wnn3QO1xdBDq3+pSrtopM9KWAzfTIua2SKMDj8
	 z9XFz06J1qJx0lhqrtHfwfJ2+IQkbHa3IEN6Vt9c70iIGwlHvKyUAOndAWf6kk25PXtEj
	 ySfA1WE8HrfJL0hqhSxAzzzfXvG+qBh0G+0rZwCgGcEDnIibmFIdSZXVTagbRzd/mCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
	b=Cc1jcK3U4579yPS8f62qfrR+DHyBMGEVdCjVHJOxPjOfN2OHNg1vwhxi4mAdSeUX3us7
	 eDuWBvWHuWFv1ODsSWoaHL68c7mq/724EjCUmPFb6KGZrJqPZciCrnpTVCeWcu/YZn62u
	 ejGj3ShdOsGoYkqSybEeZ2AlS7LSOnBixkNj1j0WDdREXcV6Se5xn4AjP4ms/qnL+nWs0
	 z/1IGikC7wDent8TWOLK/x+aRGjJgfcBWd3KoAINP406TrbBZiUT4oEYYto3xPiNQjefA
	 G/2Ad8HJvJeuLYn9YyPl7fIsIuX2AyCkHuD1VSv6MTopCQ2AQU52kELHRcU2s1DihGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P7iW/vg8";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF77606A327
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF77606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7iW/vg8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso19296245e9.0
        for <patches@lists.linux.dev>; Sat, 12 Dec 2026 06:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797085169; x=1797689969; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=P7iW/vg8+YPyO6wxrdXF/9cV/YLDbO0+XMVvC7S1JSVpdIuLuk3Vpbui0pb0bugz7Z
         j2SC1DvhGBXlRmqr5emVZr1tBuYI4QBKY3WFLyDz749Y59j0RlsPoM2ImIX4uGAYXBQl
         NdZMUHltgVt0XSkTO62DvP61IUdeXaDytqLwoTVm7oE2QzF6ogoIsxUIwfYKPKZIZk4P
         AztNmpmBb/r1cZk9yDLoN5q2FI9k06qvnexjYSdhUuZdKK/mEj34oYxvbt1pNwWmx/3m
         54h6UldmH8PQ/8RervIMpjM2LXysGkKCDYxXEDsUO6o+WQTzc1u/I6ib4SqJb2rXv/f+
         oM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085169; x=1797689969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Rnppql7v6C9Rns+l+GOtgNZAFEtNjrb6p2Or5Zn8DY=;
        b=SUHBS4+VcuUFzW95Gju5Qz8+gICABDB8yEQzJjviKEmg+i2PVsczIdtmRYnmagcjc/
         OmCFfOFIFXnL3WByMYSb2pefk1B8O704rcIBwTzSg8J6uikMk/kgAYYmMJUCqau0QZ5J
         g+2TfKqcG04o32u76501CE7izqLzl2i3Co5NovUlGNUKvQeN9MB0M86qU/YSJyjLUWSL
         88dichuvarvz7FoHREMvQN1GOSHFXiDKgAJvTw4cltZDze6IRqFVRf3G8lNPPna55hw8
         ITbbfRNohYok0hbggW/X03PRiCE7wF0wp58/vmgV9MrvUn9QO0TcpLmD/5z5TtXoFevF
         unUw==
X-Forwarded-Encrypted: i=1; AL+hErFhNqmH6YuI0mTPl7dPSlh1ME0o8obgUCM5+Ihap4V5oiGv0UTUOO2dWSWbuurpEmmdTqX2Ioj1@lists.linux.dev
X-Gm-Message-State: APuU4Z9FRSiYddWQMC8IJlJuFKHkdXYmTlGMT1+XG1C0fhvUjIcZ4Aj9
	7tL/omfFAHlYBR9aVcBGRQtKHQb82WKzfke2qFd/1PhP0nLIZ6lsocvQ
X-Gm-Gg: AZFdTZdv8k7R9wrfMsUtny7IFACmU/84SUIV5PbVG5LBu1bMkZDwEgL9nQWFq7zKoqN
	0tXv7+xDGzkvfS12SuABNWf7cafXKuMyN7zhk009sL65pemDfpkFdGbEIZf7pojmOxOa7MPncXs
	G3t+2pHyDjUtw8gsyBEVshSGJ5Vnpaano7eN1+fIMUd8h8nAYtSjcOQmOBeerLMbL2mxGdkJgz2
	d/svs50XYHo8kFyRplRAn8x0OPLOsndzCI2MozWXeS4i/GzTg20kQnJlod9UEaE1djlMZQxUH0U
	L9PyDVJr9Zp/I+vbv3r8KkwICbJQLjEr43yzWI1r4xaU3F7iJxO+cfxfwxd+dJpNGRX5GP+yQlv
	M0Xx5fiFwIKuzstAju2je0zUqwzuEofL6oLcDe/fXfIT8udWHTHruv89MoNcAutybGMumb2F6iG
	GmbRuRiK9HreYC2kKpAH/a+TRCc7JDgMRyqPCyjjqWYtRhhpM+1GSJk2UcqP4celDq8Es7otvJG
	f5l29zAe44YjHEh7jAumSHD+CeDZmT9CwDX8sHfLVcsHfZ1sESX1c3jQWQz5OVII6jb+f45KEN8
	AGuJDHEQ8OXQX0fO5dY5YOr3J0p18qDs5bwqZIqiGI0V05garORDj3RMLvbA
X-Received: by 2002:a05:600c:414c:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bc368765fdmr17340875e9.14.1797085168855;
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aeaa8fsm58046005e9.2.2026.12.12.06.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:19:28 -0800 (PST)
Message-ID: <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
Date: Sat, 12 Dec 2026 19:19:24 +0500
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
To: saadahmedcronos@gmail.com
Cc: dennis@dsine.de, gregkh@linuxfoundation.org,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding linux-usb, the regressions list, and Michal Pecio, who I
missed on the original report. The full report is here:

https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/

#regzbot introduced: v7.3.7..v7.3.8
#regzbot title: xhci: GameSir/Zikway 2.4G dongle falls back to HID mode (-19) since 6895dbdc19d9

