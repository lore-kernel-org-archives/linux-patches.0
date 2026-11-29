Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978812;
	b=Bem/rc0QhfBFW9MIBC49BU0h43+GopCR//8PooVD8lfYtyQ50H54PwZAfSFF9DSpC/zu
	 IUb2GvjqKP5eTb1Hz7wvJTTgmwI93YLvpcK4N7g+YbVwVgw3S1ZStBaLRg06VM3kVUazh
	 rc0poMT/ZJ40MIZsILPs3KeQbrVvuD7CICmKYPIWAbkwbUzx0SuovkzwIQweq8NDDX14c
	 oZm5pa/pEfKBnRrUtyRWBUlLeKAkfinDko/DCEWvHWROX0ErwXFmZ190Q/eHTQD1vKVHO
	 vxlpPWfFzoXvkLUjgX+pXTeZNJdMwPp43GGPO5+myDa3rcFGLJr7H5FzBXdV6YXfbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wQJRXm97tnqp1OwW6j4DiYTyuUMtbBSO5hAsb4L0Ypc=;
	b=W+QYWr9FKMYHC2REmKu1dDx+ZjaSFpQZMlPNgbynkCztrcPWkNBeIKmB52KfzB0JMVuT
	 j2mtj+ibXl6iiQ53f9x/ybt4A7g5sTklG106gVni1biCX2zykAvOzoD7CTz66nc1LPikS
	 GxTX9LPoWHGv8ePem8SEXocLbLxF4CrqpPAGEClGzD3qA7ri3pFOs4dqqrStau2tsiwr7
	 dkeyqQbehmBogvVxx+2E7TbIsdtvhO1YnAujHfmOdkdjriG/Srnwuv9JPPaFeVJAjFwb7
	 bOeDSitqods8Q+kw5cdJrbBeS7Zm+ZpB6TDubZS4C55+J23Z4MqJbAWpTxw+0g+m6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOgPyF44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9F9606A323;
	Sun, 29 Nov 2026 19:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOgPyF44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A945D1F00897;
	Sun, 29 Nov 2026 19:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978811;
	bh=wQJRXm97tnqp1OwW6j4DiYTyuUMtbBSO5hAsb4L0Ypc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bOgPyF44BOtNghgQHMoZEZEIk9CTKSxQlY1jkJQwKnSpXlfCJQKqBy29ASINag7mt
	 QQ0Z4oetjfrPZQYNMWfqrdSQV9zUbq0moylGnalQ9hpqWWGKbIp/XP1Octqerf5FtI
	 pYtbyPj/iWx0zjjmc57dRBT6CZsdPPoln5PKd2erDqodC+BzdhSX4Qkn4wz/HWe24s
	 WrOuCshGTayxPN3KhewJju//C0Qc98YAGlQUomxz4Q2iGegsoZgAaQOhch9YxWlXtg
	 HVZ/BS5QDCem2RCizkckKJBfC6wocPNHYYPD6nVA7eleB4zzVUnTWE8hZ4Jx9yt1PD
	 r5Hud5aMpvn4Q==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Amir Goldstein <amir73il@gmail.com>
Subject: Re: [PATCH 6.18 418/990] ovl: allow idmapping overlay mounts
Date: Sun, 29 Nov 2026 13:59:34 -0500
Message-ID: <2026-11-28-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAOQ4uxivZ2RzuXePZdkXGzVT2Gs6wC-8uH4tz6eoYNJG1_mauQ@mail.gmail.com>
References: <CAOQ4uxivZ2RzuXePZdkXGzVT2Gs6wC-8uH4tz6eoYNJG1_mauQ@mail.gmail.com>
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

> Please drop this patch and teach the bot to never
> backport an fs_flags change commit as Stable-dep

Dropped from 6.18, 6.12 and 6.6, thanks. cb6c084182d4 ("ovl: release
the upperdir/workdir in-use locks before the umount sync") stays, with
its .fs_flags context line refreshed so it no longer needs it.

-- 
Thanks,
Sasha
