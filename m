Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029561;
	b=OZyuLR+613R77OD5zM1r6Uhh1Sl1TA27CWWZ/+U1uVvX7sungj8zC1XNOiNnKTlB2s9M
	 cAYXN2dLobMendkLW31jzzSQ4iy3CODyKW4C7Aeyv3TNqzUqIL1cGXipQu9w4hlqBUNZZ
	 2stDkj5hjR2q9jX6+QI7IibMuHvs9Iw9q+eDlt8iUKCj2EMAG0fAy+jQIE5DHJgFQPwbh
	 kwNpcSmTAUmPXd/WDAvbvymEG98yrdOpKwZe51Wm4pKP+Tkmq7NPOtvpM441PfzKdfb+u
	 0TKaN4qiavwWx9/m1NvwHdnS+LxguVs7EtdBu4rRzDuAcAW4gt3lD+zASSpkTz5ddvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lu+i3t6+Z5M77zVNlHNsSPAvGC0kKUoqbfqyQbe/Lo4=;
	b=pyD6EK2CIsbdmZFoDtcgmzTQUkCHGQLwySlnCmkN+7QXbNDEOD9gFfC2y+Lsegm5n6P5
	 PwEKpWeJsqJS10506Se7DdmBfyumnw3GkQ0DH/VEyXB8hVznXe2VuUJU+njBMuzTvevQe
	 VJGM3UlOT3iu9CHfgiY/JdPAWoQBuHxq8hyu8nEXj4i0pfefnYqX4E2cX7ZbwMGV5EHgb
	 a5jVttoCtbLws3yIX8f4rqLkznSNe7NKF9NydP3DKUOzoEGm1LeVyOO8fpBFxo/sGX4UE
	 3zx8MTur527Fs+tr53mzlcy1cmLu3Q09N0l4nOXriAUpSOTheRDo5LqUyTjYOKbNVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZccqXeZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E725606A685;
	Wed, 23 Dec 2026 12:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZccqXeZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6991A1F000D9;
	Wed, 23 Dec 2026 12:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029561;
	bh=lu+i3t6+Z5M77zVNlHNsSPAvGC0kKUoqbfqyQbe/Lo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dZccqXeZx/Qh5nSriMst31ptS5S4C7Y9pBkkRFC2CXsWj9QEGazkEmwBqnbBBjkOf
	 I65fQzIoA5VLODEFb+que0o8pz0y+AhDHTykn3Bi8LtsnpXVJCOsQhXKewS7ayVOEh
	 +TEn/2Upu8e1XBh1hJiTrIYyX3xsCv4crSHd9Axgs96xCfzHyQ8Ve7rz/zBNPxgP29
	 Xk4wihpyMs1lFVNuObtZYYc0nYol7shE8tPi/IwernqlU9JcTKaY3ybPMQAE+AbV6q
	 s60Xi7Fk2b6105LeznuUtS/pqiJtSO49ymDhhb+qZgXTf1heOb0fYVEvSIew9H/Sjc
	 4VdNumJ3A2Kjw==
From: Sasha Levin <sashal@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Qian Xiao <heyheyco@gmail.com>,
	jdelvare@suse.com,
	corbet@lwn.net,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] hwmon: (asus_wmi_sensors) Reword BIOS upgrade advice
Date: Wed, 23 Dec 2026 07:39:19 -0500
Message-ID: <20261223123919.1592137-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a2571f4f-bdf8-4b08-b3a5-32084837f01a@roeck-us.net>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-680-sashal@kernel.org> <a2571f4f-bdf8-4b08-b3a5-32084837f01a@roeck-us.net>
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

On Tue, Dec 22, 2026 at 01:58:33PM -0800, Guenter Roeck wrote:
>I had previously asked for hwmon and watchdog subsystem patches to _not_
>be auto-selected for backports. Is there some formal way to request that ?
>
>Besides, I really don't see to point of backporting documentation changes.

Dropped. The way to request it is the ignore_list file in stable-queue.git.
hwmon and watchdog are already in there, but only as drivers/hwmon/ and
drivers/watchdog/, so this Documentation/hwmon patch still got through. I've
dropped the other docs patches from this batch too.

-- 
Thanks,
Sasha
