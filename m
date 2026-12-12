Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043777;
	b=sBdzDkETb01SZDOC8hazS/L27Ucie8y1pN7rU68T1BzRr3XrO/Wi49hf/mfWcfkOWZ7J
	 M6a39VmrjBOjaQm7UO+xiYr2pSDMm1FeUNQF/sKIL2iGzf0DOYGDRJ5ZmEdx1tuTSqQ/7
	 Ex0Zg91+Og7I42hVvtM80oB1uONyta8ra6oTZB2BOAlSl803fDIzOaE8YrhtWkWAxNvet
	 BKX/ATPvbIJvJWtJpiyL6c2/j48uCBUObM17WHT9PKV82YNdvNXNzGCSalAvpFsXMRvyN
	 ZOOMWGF409eEu6GsbxyU4RbGPYp5DaOU4DHGsboKJAhO3GyoXCYnGV0225BUug5z1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QBApDO4MU8f/FHi4icD+UXM4QuA4YDm7q+hFdJbaOJs=;
	b=5PxprxLP8VCKspDaE43imk2OzDRk2PEENX0pnHooj/Vp0bvdJbTxIts1jTMu5i+0ENor
	 b7/HWabvdyxrpUdK13bwtD0wFr1SiC3hQdUy20hU3tZlslQ2bQHaal9KV1EyJZmVBSUeD
	 JBZ+/oyvsU9oN+H2MN+pmzdipRJ39/m5PpPfS0yDE7n/UbaDn7TLbURMT+GvEE4ZOc/ws
	 7tGz4xi8pJOXgayWT/5ohSSG0baEoYoGGicxBI7t2IHWtoCpnlYtMCndGsLeVHqWHe4De
	 TOJTWy13Nf9quv4/DpFkkikL4puGFUsn9V3EnIlBmySJp10uQV9CfkvRFwN0ti99HqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqfXMw+6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041F4606A31A;
	Sat, 12 Dec 2026 02:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqfXMw+6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D751B1F01562;
	Sat, 12 Dec 2026 02:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043776;
	bh=QBApDO4MU8f/FHi4icD+UXM4QuA4YDm7q+hFdJbaOJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EqfXMw+6qBc//jyctQNYEo+R2Fo4D6XlUP6vOw65ij2OEVpfB9ZrEMXu7blX5gThZ
	 YDGOgxoIMIYqIsApiRY67Qy9IU5APyvumBDjGSJMQiseOWocwzJmkufRBwG+zbioi8
	 hK8Hx/ZxttLg5VOVNttBgSph0apLVHK8CUFhs9TMbZ3i2Vv50N605GoCBCj7h/JU/M
	 dbQ0N1DQpBCijQVyS0T0Tl/83U9+9XwbRUolbQysNv+2jZjQiulJkLtvHWUiVbZGK2
	 5K5k4YDmoqu90tOY89k1VD09EOlbF/6XcLuWkEHexZ+a2LABTeB7DizpUDQTIMK0lw
	 aVKSg7qFiLc5A==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Date: Fri, 11 Dec 2026 18:49:28 -0800
Message-ID: <20261212024929.155992-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
References: 
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello,

On Fri, 11 Dec 2026 12:06:14 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
 
[...]
> Lorenzo Stoakes (ARM) <ljs@kernel.org>
>     mm/vma: drop mm asynchronously in vma_start_read()

I found this patch (commit 05ba2b7861c2 on linux-stable-rc.git) breaks
!CONFIG_MMU kernel build on my system, like below.

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

I confirmed simple change like below fixes it:

'''
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1719,7 +1719,15 @@ static inline bool reclaim_pt_is_enabled(unsigned long start, unsigned long end,
 void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm);
 int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm);

+#ifdef CONFIG_MMU
+
 /* mmap_lock.c */
 void mmdrop_async(struct mm_struct *mm);

+#else
+
+static inline void mmdrop_async(struct mm_struct *mm) {}
+
+#endif
+
 #endif /* __MM_INTERNAL_H */
'''

The mainline commit for the patch (75404e07663b) has no such issue, since the
function definition on it is not guarded by CONFIG_MMU.

Maybe we need to add another dependency commit, or add a quick fix like above?


Thanks,
SJ

[...]
