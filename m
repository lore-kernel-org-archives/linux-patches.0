Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437270;
	b=y3Aio2ZXc+h1f1VS+SpeMoNiIVcR7jWITOlvtHV70ur+tnAB/xkvWo0xnu4XKrWoum7c
	 mrpFuo1pmsUs25GDbw8vnaXIThAZuy5tnQtCbk+J54Bw+et1+K+X/wmefZSNQDu3szMn2
	 GSKxy90BLA6pKbZrGmoNpbZ2YfmtSKb5baD6NPaTbC3hYhEEIcHDG3hKc7B0X+Q/Kbrvd
	 DmO+5v8ry5Wf+ftPMdW9ch5GENKYzSQ4PIIyrwE8lJxc8Rz5uXrPDa+a20tZpJSlu+znw
	 KEx/6nuWOmySXciChLJK6PmXxDQc/DiCZv9X/ZkHj+yaRht/Cvack2oN7XnTe9RPd2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
	b=KcbOkd3SE715Oofkf8bSvma9mVj/esL0C42/p0sbtVcOBQjnwLQnrwzEKdCmEZd42aG+
	 jr7VsUtbFTxBvDgLFJWDZN/bT2F0G6b7Ru9MORwR9qRMSX7AcAthlFaD5YeflLc16jh3j
	 g7gx3nAHizPV/y07izlyidzCa5CNpuaBggyE0E2KU60lFXPAmM/oJERQQcXWg3UW0Hr/U
	 3ZVOLddBGKQVeUrQ6c0aCl2o1ZBUxQyhkFWytMrQ/357cLEpjx5lsSy/eD8RlNIobdZ9T
	 we7r+qo0yvllMYapXA8Zy76UiR+HXuHe/noO8KsmPDtbVmgmMewooPubsbg/Ip8lwpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jark65a6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33BE606A32C
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 16:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33BE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jark65a6
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4cd576f2aso19108607b3.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 08:07:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437269; cv=none;
        d=google.com; s=arc-20260327;
        b=SxRC22pCJWhEsl9I+zK0ixjIrlJKsANz1AdaWNNXZD6BoFQ697zMnb3wX9WXXQEcj7
         dkCaugrnfFjfJlfLnY3aKQnKAZceEIQxKxocjnVlC7Y1qIH6mtJtlNjVZ36qd39Zdyus
         OF7pZriCW3CW4swmZ5RAiBoMu8hIVRNA+7y8CJ26R/sZczuD63THg1nn01Fc6aI7Y5vg
         VgVvZ+zUtb0gY0hkaMDizkI3ioWSiu8vuhSfSjJbtgdX2yAW4twPE1aJ2nULw6xtMM9q
         h9hf005qNvBy55MvvcZVhUsf7/jdG7CdSzgB1QgGb5N/91CSv2Rk6Gt053s1aQ+LiqtN
         83Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        fh=lrvDbb6eOSF713YJcnLbL+YTkyn4Ob/oN5dBN9Tvo3U=;
        b=cb6d3VForAroLUUjaZLL/Y4P+y8Xz1N7c7KyyHIs///572y44vhUK248uu3+z9OB2a
         ugMFS8ld8gi79hk4ZNSqTY4WOjn8agIccD+u+R75WQU8X4mCa+MEpf5wUSPwVkdfdGCU
         uCvk+B89dhvypgRN4zc49gLRAnl//vw/dwnsUIYN5OHf9K/GZ9SsEMOpUgPnC5Aqkhs2
         07ddv8h7zZSBglTd0g4XWTWRPfS/JOeun6nOu1ZpSxdAErgeq00xFjAcYd2x+iMuZGVj
         xI+6O+5RXWs026wDUKDOdwS1QdkxC/4M1WcSIoETBpHKcobb8/24i71hMdCvjjcs7Vzs
         /QZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437268; x=1798042068; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        b=jark65a6JUDakeP5kQUILzivqRCDBcILhk/Is1kawMn6fS6rUgxGJNEcwxrf/YAL11
         BAl0dCBAkXgQqOkMbmnEuEmKg2siwRKk64XzmB4iJYg43Mt2Ub3Dl7RjJ47gon1dWZa0
         rxv0+iltx0m7LFCdPNSug9YaH6FIUKLHyah3n3UQD5FH8XFn2csyrzbm2kH0WjU6XsxN
         2IOmNere/Xz6dF/0SIAAfq4nEbkV98YejNv336r9rkPblqCBIXWyfVPJqw3T2jhLyxJ3
         5QGZzblZPBZ4xea2m76UMQlESV9zAqXgxtzuHvKUtpfD1EOK8ZUGr76C+Pb+ahKUubnF
         fBZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437269; x=1798042069;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XhXtScZtrxxgpdwGLdM29LmA7lGLepQrQvR+rd6Y0W8=;
        b=GZuJrrpn+nQKzXDeg4nU7KvKlPlA/efCaFTr6OVCo/lGHGL9BJE2VkoQdIv5YJURmh
         VFm+x95fOOGj5shH465UbAju8Ep+HXEOjv4qElK3eYH/fZDJ8rwLNROi2dWS3Tf5qc1s
         OeMUL52xeJ1OpVDt+8FaRsMq+ryi5x5JhajFjuHC6s8ZafNYVEpx8ppZCQDEQYFO/mRR
         KRzm3L3VL+jfFhuNmwg4WI7RV4myKA5t56S+wJIoO2aF4JF2MSuscY/p3/GRvtlhWXX+
         fPerSr4faYfm2gnW6bc/bE3nnu47AKJxds6nQdxDzRVXusJu9hPxmFiPU/bR3fLYMBXB
         d/1g==
X-Forwarded-Encrypted: i=1; AL+hErGaPHboF5DUasXwAJorFMbIqgzK+mQyccYASCMwDuTdqouPI5TFJ0kFguEdnk0wmzwBuvxJn8Py@lists.linux.dev
X-Gm-Message-State: AB4q+uGEDt85PTyEXoOl33Xgw9o7sVI/0Pq2ytS9b6v3+uQZid1tHbNw
	YF8DQCPgPdlhR/9tukr2sWEJjyWQpbndz7DQR3TW+wAz2kBhqmUscDrFrq8R5Glz326QNL8ejnp
	P2+hJ+kzUeH4oVqEYpCwrNs0ZcsjoGR8=
X-Gm-Gg: AZFdTZdpFy1XPyWQPgYcxhRnLKY1KXnYo6FVdhTrpQYJlfPTROAkG2Vws1VJ0JOtZtH
	Lc5PvRBvSDxQPkt5hIKugc8E+6FqsINM5xIRfJE3HxrmfvLrYwNoZOW54U6DUABNmqayriioXmq
	wwXUd4QgwvPhHMJ7DT/wIy0xS524f/vxU7xZADA81BsipKitqMxwmWHRrG7uyDv5q36uYG+f+rR
	Uvw8OLdqcWtQp7JYWbf1lsnCtRxi000g40c/jw4EiXgYU0FkVt7RW0ZAps1RQWwt8KQ/Memf5PH
	ABWPil/1WDMwTYP7iJdLgV9TB/fdxMY4NyOGrF1cUiJl5B4AK8j6Q9fWR5pjFcUxia7UxAwKYea
	pbF1XhF48F/wOem/b1Tbws1speVW13CYR4ErSBAv85JribeH5miu0GB9SYz8GF3WjzJ6nwheISr
	CaME9n44eSd3Nb
X-Received: by 2002:a05:690e:4808:b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-680a5ace62amr803657d50.101.1797437268410; Wed, 16 Dec 2026
 08:07:48 -0800 (PST)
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
In-Reply-To: <20261216145410.906987165@linuxfoundation.org>
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 13:07:37 -0300
X-Gm-Features: Aa3M54ri9iDH7XEGDIEJg1OP0KGl_FPPtgfkuXNxgWbmHtDfs9eZ869RQg9A6FE
Message-ID: <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
Subject: Re: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for
 PDC secondary mode
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Thomas Gleixner <tglx@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

I built 7.3.10-rc1 for arm64 and booted it on a Lenovo IdeaPad Slim 3
15Q8X10 (83N3, Snapdragon X X1-26-100).

It boots fine, and the hid-over-i2c interrupt storm that 7.3.6 to
7.3.9 have on X1P42100 is gone with "irqchip/qcom-pdc: Add purwa
compatible for PDC secondary mode". The three interrupt counters
(touchpad, touchscreen and keyboard) only move when the devices are
used, there are no "incomplete report" messages after an hour of
uptime, and the touchpad and keyboard work normally.

Tested-by: Gabriel Almada gabriel.lmd@gmail.com

Thanks
