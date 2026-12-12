Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066108;
	b=bp/SHMzkItRq+6UI/20UD9/4CBTyazbFVFsPxfISMU/pldBB/gKu4sgSZYUjVO7DoWdO
	 GQjV+ssBuH+u4/+m45H57flcYR6OJQUU6Rb8J4+381L0YUQu6+e0FzeiiHXi3rwXNKGog
	 hsy66Dzf+x5i/3bG9jRKMMluRofZOV9xyTZN+S/3wq+rhNaZ6uHlh2wBlQjFW8QuenuXO
	 lYuHmgX1X1bYN5hWd4Rkss/q88Zkk68yWGHmJzeM8kNqojtyV3ZoKb6L7G1bj2TrWPu9G
	 xE7Lm48lcFHRm8xjUqAa6Bv4zN2SNQhZTyue3yqKrFIEKnjyFNYsXlrRs3WeFdQ2aPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T3zqB2+4tRCQiKCGQYqd8gvMX4AadH/5uaxIttCWuCg=;
	b=q153R4b7pO2PLNtpFKSPovceUW77EPNptchUIXKQwvBnX2YolKZaSPiZtAXh6iRLVKqY
	 GsWGWZ4afGSdNiX4+Gau8qu6M2mMW0IDJOBLN/dONjiEOAtRU5lpK0zBodDXy+yhQNmn6
	 IxurvMp+kepHPTNsS72Pxj4buGi/Mpq8+ef1jrQkEdvzyDpfzCyt8MXmv8uDfdnG4syUj
	 u5lwHe4Ir3Xb4+pTNMzB7LLZ7ZoAJ8ql06cTr57sXUtN145jxqmG+GxQBcLc/laWB3tJC
	 Cq+dvhaid5RjG1hLm2batruWFD+Q4tI8N8e0wVIHXjD/+RhRshVQgK6eOu04L71qSgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="uVero/nO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653CE606A31A;
	Sat, 12 Dec 2026 09:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uVero/nO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F711F01565;
	Sat, 12 Dec 2026 09:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797066107;
	bh=T3zqB2+4tRCQiKCGQYqd8gvMX4AadH/5uaxIttCWuCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uVero/nOmyN+yS33OtPWz16dSzEKyt0KlhwTGqDYScXM1bCFjiSMmjp86ZDfO7/DO
	 vPc6LvJjMmQZ/SI7YtLrz//ACwxrZK6fo7f7w/87DvAzomV6zDEb7SzxvbLjBJNq7r
	 lLQsNk4kk0y2Ibf/6YihKIhIGtySkch+k893JMb4=
Date: Sat, 12 Dec 2026 10:01:45 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: SJ Park <sj@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Message-ID: <2026121213-treadmill-veto-9357@gregkh>
References: <20261211105211.123655142@linuxfoundation.org>
 <20261212024929.155992-1-sj@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212024929.155992-1-sj@kernel.org>

On Fri, Dec 11, 2026 at 06:49:28PM -0800, SJ Park wrote:
> Hello,
> 
> On Fri, 11 Dec 2026 12:06:14 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> 
> > This is the start of the stable review cycle for the 6.18.68 release.
> > There are 583 patches in this series, all will be posted as a response
> > to this one.  If anyone has any issues with these being applied, please
> > let me know.
>  
> [...]
> > Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >     mm/vma: drop mm asynchronously in vma_start_read()
> 
> I found this patch (commit 05ba2b7861c2 on linux-stable-rc.git) breaks
> !CONFIG_MMU kernel build on my system, like below.
> 
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> 
> I confirmed simple change like below fixes it:
> 
> '''
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -1719,7 +1719,15 @@ static inline bool reclaim_pt_is_enabled(unsigned long start, unsigned long end,
>  void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm);
>  int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm);
> 
> +#ifdef CONFIG_MMU
> +
>  /* mmap_lock.c */
>  void mmdrop_async(struct mm_struct *mm);
> 
> +#else
> +
> +static inline void mmdrop_async(struct mm_struct *mm) {}
> +
> +#endif
> +
>  #endif /* __MM_INTERNAL_H */
> '''
> 
> The mainline commit for the patch (75404e07663b) has no such issue, since the
> function definition on it is not guarded by CONFIG_MMU.
> 
> Maybe we need to add another dependency commit, or add a quick fix like above?

Can you turn that into a patch I can merge with the original?

thanks,

greg k-h
