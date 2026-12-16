Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447526;
	b=5RHh6OFFvPXr/lT7N/DayubCRIJAiRAsAq3GWGZ6wmnXVVvcB6noW7u8u5mYBGq9NZeq
	 t9A25QdusQ7ViEDDerAImLbzb7nbnqyyKKvMQk2VcIApq2RTRWdH8cSOl21LQ8OhZNAPh
	 arjbsDj9EzIfD/BFDaGIGrEHmbfCQ65MvPyCq73wmUxW4/4izOz21IobfH340lLd+nxQt
	 l8cofjp6Hg6CCfL2wnafKewn3PWD4O+etgKfEaP7LCAl9wu/lZ8If+EwujaGjjUfUrL3k
	 4zNLebsTuBMWk90iYIOW+jsIgMIJKklwZNGo9Ar4++J6CmPsMrsaDzS4n6RSpc93q0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
	b=z8f2aCnruxfMpukdetXjQsfjx9suM3LHl9cim8sMRhk9DumeY6coVzhFQmADWeDaixV8
	 yvojAmfNwPtYiZrVjJ+ccg1xAeART9qMqTsGU7tsZIdcDZSJsJ9xKObNaReUBRupmY5nG
	 yL9PYAUSLkruTcb37fr7N7oufFGGUQhExzlSYzQVaCXJ1j/uwbhqPwurhDiUT3dYLp4WS
	 g92jVb5j0yHv2mpFeGGzDufHyfVwLQpuYUpKhPc2KOqZhXESjrqjrOo8JcJr/mPLwgVC1
	 tLdlohNpso9R6mqOdMsF1m596KdrAUis04GWjl0PB/x4fe7R1SxfIfES2rSLiku2qRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GXNLliK0;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D239606A31D
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D239606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GXNLliK0
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f429e7f22eso4545ad.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797447526; x=1798052326; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
        b=GXNLliK0++w3f2KFp5xenEbbk7dJ0TqRYJAgy9SCsBr8btyXCUQYjtdf/9cY/l4wR4
         wzfEGttH38dEtbC0CXs+Etb+GeaLO3+ql8lKB0+eLx2SlejfqXh1XO6HttzxrIQVKF2K
         V8nDLkpbVoh9q6deJFn2IpzTyv2mn9yYIr6AuX7FbqR99e+Pr3P8XgPC/oNJn9bHjXKK
         rvM79tDVVvc6IP+uLzHJFeysPR1SVE7f0s9zowrv6/CdqpeZXBlc1sZpMai53MhkOeM7
         0BrTXwf2D7/TndSWqX3bMvHfAPwbW7bkG5zNgwfK0diaPKmcM4UM7ymZ0QKJFuQyF1Oi
         Hqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447526; x=1798052326;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GkrfzR/t+ZaurKpbLzoXKPm0qlw88Gdly63NpPyRNwk=;
        b=e60u8/LlnR1ayGY0my3AWX+IqJhZ8NDzyy9mU3AbmEoJVGcPcJnd32xXVk2RHGZVCe
         bsXSB/vzUmxwsx7euvtV/QLwGcGMMQVv0r4T6BmD88AsbC8igs7vI6YY3e2myKcpweBp
         3xvrjrzTr8w71ncGg2x/ltu5FCtivTNkqmUD5dg2u7SO/ddtqWnptt7emyuhUjGF1Uvl
         udlYtY68eX32Keh5r8LydfALMx6Mfo14QgBu1cEft65cxrsiPFOSD3ObC4HkGHHR5tI+
         /cX2mna3oZB5jnV8mpFbpYzGzXCrVpCj5jz0WjANwc61YNVbdLQMEOHYTB/Ehf6ZfW99
         T3pQ==
X-Forwarded-Encrypted: i=1; AL+hErExgc0IzSNaatvEleECTD/iMQe1MSupALTXVEY8/485YojW6wB5v7cHNcIZJlkbMAETA+Z6FkmO@lists.linux.dev
X-Gm-Message-State: AB4q+uHBOWpKu0GhWvLucdTzq4IbCeSD+GMkH5QjYdZocyjMXsQ5sMbi
	gRf0HUUAtPZyz8hSa+d73c6pFVrmEPPzWjpueEwPu+nalMSDhkrn9su4yORyaiTLgA==
X-Gm-Gg: AZFdTZf5wNd6JahS6TWvN2RmFkVEnMzA57Ex1KyLCj5TyEWhZZgU2OG98p6UVZQ/w7H
	MwD042c+cvw6oBwC+2kKdzPi8cns9UAXZX2shN1Y7a/InfS8RlEKLxTdNDOTM8dxu91eJNXPuYZ
	sMDmmKNcXbvfhk5mwyiyL/wHsVkFc/M3cMnRFhFpKNE/ZVjw4vIip5mGuwDInml5pFt+reDrEjw
	u7QynRtR3bhN0iBNPwIytKHDsaa4Si46bU5ZEsGC4Qe2GFwLE0OTYW85ZCypen5WvS/ADtUIlj5
	Jniup9hLvbbeHbL3AdX0owZ+dQxtt1+rXNyssfVFV3Gbb9Fh4pPZ9ztfpMQdidm/KjX62e0NL2y
	P+S/ZftFyb8cjHTSprmfI3vqaiF/kRMF+Gnnneqp/O1cpY2nj9mD0GQIRzxuQPuCwVLIa2yPB/i
	FA4UEC9d7xs2L+FQPqdCVz37fy2wLVfZiO6GzMRETdVU6vqc+av/1+JyiDw8pmXaH5y/ZwhZMib
	yNNuLLFKxG+AFh6+3nFeegpr7TzgvhQRD0fG6QnwXtKM3sytvPKU5pPqQV9Kvox9oWDYxbjSewR
	3IhvTXUzyFrc5E0JNoza3XIsVIherePFpdAtw4FpykqYSB7P9UynoL7UimbWJ4sbdkmB2pHWsVI
	HX2ipXzWz9e4HEPYtN7csshMs6lNOdS9sE0LpFGRHRI4moJSqOwAaxhdOGh/1XxLOtQNeLJ2gQb
	Vf7SDLtJ7ThD5BST8F9ee1qXC0d13+O5dhNlm/mb20+/po4bJIF7BH67qkgDI9JQ246/N7u6CSY
	sZGvAzWlAce3F18wEj0N9z6H6IH7HKWKzil0C4n
X-Received: by 2002:a17:903:1c6:b0:2e6:1013:ad57 with SMTP id d9443c01a7336-2f53decb183mr432145ad.12.1797447525321;
        Wed, 16 Dec 2026 10:58:45 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d98sm53542165ad.19.2026.12.16.10.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:58:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:58:40 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: gregkh@linuxfoundation.org, aliceryhl@google.com,
	patches@lists.linux.dev, sashiko-bot@kernel.org, stable@kernel.org,
	stable@vger.kernel.org,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>
Subject: Re: [PATCH 6.18 400/986] rust_binder: validate handle in
 get_node_info_from_ref()
Message-ID: <ayLfYC2JQ09sbMTJ@google.com>
References: <20261216145338.759917526@linuxfoundation.org>
 <20261216165149.20082-1-ojeda@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216165149.20082-1-ojeda@kernel.org>

On Wed, Dec 16, 2026 at 05:51:49PM +0100, Miguel Ojeda wrote:
> On Wed, 16 Dec 2026 15:44:19 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> >
> > +            if node_ref.get_count().0 == 0 {
> > +                binder_debug!(UserError, "tried to use weak ref as strong ref");
> > +                return Err(EINVAL);
> > +            }
> 
> 
> This causes:
> 
>     error: cannot find macro `binder_debug` in this scope
>         --> drivers/android/binder/process.rs:1176:17
>          |
>     1176 |                 binder_debug!(UserError, "tried to use weak ref as strong ref");
>          |                 ^^^^^^^^^^^^
> 
> The macro was added in:
> 
>   2847d9ab088b ("rust_binder: Add dynamic debug logging mask")
> 
> which is not in 6.18.y, and which in turn needs:
> 
>     0e62e4f3e56c ("rust: add `impl_flags!` macro for defining common bitflag operations")
> 
> In 6.18.y the driver uses `pr_*!`, so I would just do e.g.
> 
>       -                binder_debug!(UserError, "tried to use weak ref as strong ref");
>       +                pr_warn!("tried to use weak ref as strong ref\n");
> 
> With that, it builds for me.
> 
> Cc: Arve Hjønnevåg <arve@android.com>
> Cc: Todd Kjos <tkjos@android.com>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Carlos Llamas <cmllamas@google.com>
> Cc: Alice Ryhl <aliceryhl@google.com>

Thanks Miguel, the amend looks good to me. The binder_debug macro is
gated on a debug mask but UserError is on by default, so an
unconditional pr_warn() is appropriate.

Cheers,
--
Carlos Llamas
