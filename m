Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474943;
	b=ytG3CfTliZtGssw03JCwqc0pc363iQAs83Me4pL6kbL4f7i2+pFbwo+dmoUeSlBsCvMM
	 F8bcH1bJFikl/aA92+1Tczg+iExkyoheLaPmkj9fLU29qhoAfqjCfyc3/UbmX1s41ZiOc
	 Q4zh6GTFqYZACJWbaCOc+rdhPnvm7CnGfn8/3FJrra93HZK8lb/EoZsSinSfuaK0v1Sd1
	 swrEpQMor76YY3UatJruGV/ZSIGzTzfNTJMZAuB+nBjEsqPPb/TpMOO5PLnsvrpelics2
	 n6dOuL0qZ+C8bzdpzFo3cAyOW7vcL2YL0Ir9ejLN3WsGjQlmMUROZH4UuhPZVdr5Eqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mNiki7MZc3V9ZbJ+eUvqhZWiG6p8i2R3ixTj2SS53lU=;
	b=mjzKmtNBO/4dYyT6d8PF7zypsdFMoPtpC/LLNktQYPEvXDO735Q4RmW1Q6XKTPc7ivL6
	 Ap3CvmTfFkpekiWXKaC/Yo+6O+RMGenL2hTLDFKvrWJP2Y12hmkrgCa+06cv09LF9pF24
	 HS0FCVhldsVEQR8iQ1hK4agcWzJLJ0naQ5GACAPlPsXei86EwzfXrsS/LUCuE+Dk1nEVJ
	 zAP9KR/S62ysT1PJnO8M2P8Ol7/Ud9sTcf29P+VNLOxGZGqdZcXAaKXziH0PFXsTzAIzx
	 B8Z9xL+kBSmwiXxawiklYntg65g9FVrJa7Q/gs06abo6bCH7KpLErYfUE9ZuDXsU5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbaTFai8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A158F606A322;
	Sat,  5 Dec 2026 12:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbaTFai8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6693A1F00A14;
	Sat,  5 Dec 2026 12:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474943;
	bh=mNiki7MZc3V9ZbJ+eUvqhZWiG6p8i2R3ixTj2SS53lU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KbaTFai8Ip5soql0jnN4E3km9J7ZqJNCPUyEohV5KTdF6s5gy7qwS0uWqR8wHvpe8
	 wjwv6lGJC/Kx+qI/xgdiyKDbmlnjl0YcAE7NOYZ3qqK1l7L0hYRwePTJcH6jdoK5Cu
	 bfmz7ndHljVCtGBxK0z0heTUWv3z/NrbpGUt1Uer6AUhTQCIQKt64Q+36z0rWxuInM
	 J6+pZAIodDBj9eARvOahQ3pk4wtOGJ3C5GPdfQmT3zc6dBjYhxXcD8nIlkL1/HuqT5
	 N55XFLwg8/MkaYG5+jIDuxX+oQ0+9Ekxbc6rMylRm1Reg9E53Y1pjZcrnCCgBIviQR
	 8DMvKxvStv7wg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Ye Liu <ye.liu@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vegard Nossum <vegard.nossum@oracle.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 023/403] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Sat,  5 Dec 2026 07:48:51 -0500
Message-ID: <2026-12-04-2-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260906181100.reply7-sasha@kernel.org>
References: <20260906181100.reply7-sasha@kernel.org>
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

> Dropped from 6.12 and 6.18, thanks. Kept in 7.2, which already has
> f1cf8d2f36dc so the obj_cgroup decoding is correct there.

The same 6.12 patch was queued again in October and shipped in 6.12.114 as
a4c940ab3f79 ("mm/page_owner: use memcg_data snapshot to avoid TOCTOU in
print_page_owner_memcg()"), so 6.12 has had the type confusion Harshit pointed
out since then. I've queued a revert of it for 6.12.

6.18 gets Artem's backport instead, which tests MEMCG_DATA_KMEM.

-- 
Thanks,
Sasha
