Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733128;
	b=en8ij+EJY3tTcwezv8/oxwzxg0pNXGo3JGrSaWNtBdZFn68GzyGT1DoARKMAGoBgKnhg
	 e1kXZLHE8W5sjzUC6Quwxj5Q/HSBHna7mFwMGhVMkcjgfGhSfqrrylhTxbrZPAEmD9eQe
	 q6hnEoJvh0l4dD9oydbbf4NGhbLI9TL6TsUrYb5HgNgAZIWHpzDRj8QC3pjwMdxmyCH/E
	 F089s6fUuX7uDlY7ODhbm/wmDs5zqpK04IXqbfxSxl0hU0bBaRosB6FfDKp+QysfNWgAy
	 Jkst5Dd/qGzww/rPfpylihIpzI4w9RcgpYJtvjJNCrWpx4c7nXxyk+7NfdJKS0/iyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PlQqBkxHt/UAXfsgxByeAmfds9uzrCvH0TOmp6tLrYo=;
	b=Z7ZnO5u3NxFmu3cJvi23rJlLnHOlNOJlEtfSUq0KFQMSx3u7DPqIEa18cbtvPFDSjZD6
	 On6ACuML0+LaVwQgFSIiuWcJeQlo0Q6lRx9E7peoOJlUAEbpzokCZysqHRbaDIkP1Q3gy
	 NCyc14omIB4UJKIhAvOfgzw4kNhU3IOOwxaQa7p9FUvd97WeBAhSgf+UqL/EnIfbClMTi
	 ZoS4IbxznrWAvXWO/SbYFU+/hl+LUmH9Z6E928LqGIfCAjON4DZLvXRFKlsEQPLrWjzjh
	 zpf5o4tpvbmqZx8F9AcQlyuPeu/H1nO3zF9aDTv310rREjfCO/TEWUwvCDJHdqBPtng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8uWcXvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D40606A332;
	Sun, 20 Dec 2026 02:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8uWcXvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778191F000DA;
	Sun, 20 Dec 2026 02:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733128;
	bh=PlQqBkxHt/UAXfsgxByeAmfds9uzrCvH0TOmp6tLrYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8uWcXvpC9RLZtCTzuSHVM1+U9ntFvachtYOLJIL7wVcxDMAVWFcrvcS8c7Dt7JSp
	 c/wxSHOD4jORw1LlTHzHmWzNdHVITWdVkAopIBHylol1SFNhcbGKQr+V4v83wJicBL
	 HS9imtyhFViDQxU5aVsz2h2jYCLcy90dlyjpO6tz4l/8KKBXHICqwFdFdzFkQXBGnl
	 SXCUW5/04hStzXvkcLcQlWJQDTuo47qPbaidX0rOAoB3FkgkkdEfOqLL7xXiE+lGTK
	 eGZspNK5hDkPFzMfPjk3gKSfPrW2gNXF4mqhjfv34dkzX/X8fY0ygOMFtZ8BK8Ahky
	 lH4KOoCKCOr1g==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 286/747] net/mlx5e: rep, Fix races between devcom PAIR event and uplink close
Date: Sat, 19 Dec 2026 21:18:15 -0500
Message-ID: <2026-12-19-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <84e0b8d1-fd1e-4eef-89fb-2a839dcad95d@oracle.com>
References: <84e0b8d1-fd1e-4eef-89fb-2a839dcad95d@oracle.com>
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

On 12/17/26 19:14, Harshit Mogalapalli wrote:
> Upstream already has 8f82f89550da ("net/mlx5: Refactor devcom to return
> NULL on failure"); 6.12 lacks that failure contract. Both new helpers
> assume it.
>
> Let us probably backport this missing prerequisite or drop this for now ?

Good catch. The 6.12 copy already went out in 6.12.123, so I queued a
6.12-only follow-up instead: mlx5_devcom_comp_read_lock() and
mlx5_devcom_comp_read_unlock() now test IS_ERR_OR_NULL(devcom), like the
other devcom helpers in 6.12 already do. 7.3 and 6.18 are not affected.

-- 
Thanks,
Sasha
