Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663535;
	b=XPRKpqvPcz9gg0gYc1BuYA86HYaAeR63+co/FHW+5dIOykvCf4zX1Ne4c8K/nZWgvfNM
	 uR8Q8ghJfFEqgKuixg9jwW55bK4hIwz/IUSgZ2vheSWhhGnBxMXRaDFhY1iPkYcMj6R0m
	 FZVAkBdvoFmLxKqtyuk3qk8HQ/cJ2ryDeBlhHzwRKeFX6mtiPO49d0NNnT1iS/48pwsig
	 PNBGzC0Lh+37Rw0kWl38qn2El2CRY9baelBMuZyyI/zZzr6gHDol/irc6F7wWOfMMv2MB
	 cvyd4n0z1w9P/ZppwnvVpr4T3A/LiIfmpl4yNklEFPqG61/PuQQEN1sjl5GO7v5ir2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TGHQWZbkaGh8EUGNl2XRpG/OvxrDAX49apd16E8yg4I=;
	b=z0EAU36ZRLQmDJarpPLoC20swkVkGsg32Sxkq2gcAwP/iTbC+s6eCjtdZC/Mi/Us+3Gd
	 T6AmJj9V/sHSqSs4DBpTYrDj82XeCaF0YFvqnpqvvvSlQcEd2wjjkeQWmJA6k6dTTyFd3
	 tUNQ/0roM/x0JKmYwmTVtthRCV/DWMPTglZtNrjEKLK538YJJ2zlDZkeqawCIecZ22WFK
	 lYTXwWeaRLsC7C0wygThCv9dRkQAfU2xA8GJmCFktgXNXdyPdFVFg4rcGZIMR34VL5Aav
	 IJvJaF6v7hbTSKapokkHBLAsCmlKOSn+mSPIJ5vKvpuPS3D//qXfwPRsI8d94RHMIFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMBz8MQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEFA606A684;
	Wed, 30 Dec 2026 20:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDMBz8MQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95A81F00936;
	Wed, 30 Dec 2026 20:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663534;
	bh=TGHQWZbkaGh8EUGNl2XRpG/OvxrDAX49apd16E8yg4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fDMBz8MQ3cBIHwMs4q+jtxnBGbzffo276SVO6fdLOAlJrIUV1Iz8aWRJ29sfGJVE8
	 WpgOkK/kE2ulUVmEgdAUPfVIJzedFj2i6yITjlFkhSzISnpEEkI/v+t/Z8ny+kvvhA
	 A8QUH6DXHa+E1iW51thNUUIgVZy/ZWPwzz0pG4GY7DqwKA91fNW9TpkLF5O+iEEbMS
	 Cv+SoMfOwxbPMbTu4ekjwWoDTK2qQZ1phbbI8mJ1QGbv6JjGY0JkG/3eIZcH9rDSo+
	 WcGNW1uCPbp0pjRq09jKVvE+lauyq9du+38vTXDgh32FAqTwycWFwARYZg/68o3BrC
	 j9GVyRjIXrvgg==
From: Sasha Levin <sashal@kernel.org>
To: haru@ten.jp
Cc: Sasha Levin <sashal@kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] fs/ntfs3: zero newly allocated clusters when the request is smaller than the frame
Date: Wed, 30 Dec 2026 15:44:59 -0500
Message-ID: <2026-12-30-1-daily-reply-0027@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226221609.24269-1-haru@ten.jp>
References: <20261226221609.24269-1-haru@ten.jp>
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

On Sun, Dec 27, 2026 at 07:16:06AM +0900, haru@ten.jp wrote:
> please don't take this one for 7.3. With it, an O_DIRECT write can
> overwrite clusters that belong to another file.

Dropped for 7.3, thanks for testing it.

> v7.4 and mainline already have the commit (4ef75fe99826), and the code
> there reads the same to me. I haven't tested those.

From reading the code, v7.4 has the same call: attr_data_get_block_locked()
passes one variable to attr_allocate_clusters() both as the total length
and as the length of the first fragment. Mainline no longer does that since
45ebf3c460d9 ("fs/ntfs3: account for delayed reservations in the cluster allocator"),
but that one is too large for stable.

Konstantin, could you send a small fix for 7.4.y, with a separate variable
for the total length? Or are you fine with reverting
4ef75fe99826 ("fs/ntfs3: zero newly allocated clusters when the request is smaller than the frame")
there?

-- 
Thanks,
Sasha
