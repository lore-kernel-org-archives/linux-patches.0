Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029550;
	b=v/FKvCqcbv+WZ4NiRnZ41dQq7W+6Atb7ZTpqeReh2MUCt8qwUXFQCh4Jbruv4zQuPFiC
	 Fdw4URE09sBZhVYid/ULJLdympqW/PpDlzdcmKpq6yGfl1puxTuoC4eq6wprbf5nswizA
	 FcytwzQMjTMQOWQiHmiFwIUYJlJitBycAxrU+9F3TxFnR8fufIiI+xmDEyEKgPSlJx7MS
	 kWDIsTIbhxLnpR29C17zJDrHa5ULMtA0gM/HHhJhqD0s+6VzJYIGM+EjFvsoLC6uZZsiK
	 b4CtGiUGqTz1mMzH/XKadn36EDvFDUmM2zYJC6xzt3fnNhA2nVpxhWozDmvYcq7DCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tYIdG4FcCxBAS3yRBNQnP1u4ytQ5uJ0xSSYaNujaafs=;
	b=289dj++0K2WKSglmM7YQ6zqt9Ns12LpE3BcxsDPjhPoqLXX3LiXhRIc3DgBirA2x85Fs
	 zNIA/Rt3HSccOpdrFpMq0gfi4quVgFNze9TRrhnU0W/jSfhU4IaIfIvHR+m/wPtTSo5G6
	 WjXf+cpSlq8JFn0lygIL7fnPD7eWpRWd2vfzeY6TiuXjKiHSFgCQYBw4Gc9vY53XpWrgg
	 XYgWxB7XaerX+NCNGHBfOe0uZ0IybFS2LYZozYPySxJV76F/kM9Q2a+rnfygj6TuKyyIa
	 4sQOnWBrl/u3j3uMVk4xoTfhqSuMjy9ogZyyz5ZWlSN/Dp+p5jyoRsbDv+cl63NYKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikGMA87L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BEC60A2633;
	Wed, 23 Dec 2026 12:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikGMA87L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297CE1F000E8;
	Wed, 23 Dec 2026 12:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029550;
	bh=tYIdG4FcCxBAS3yRBNQnP1u4ytQ5uJ0xSSYaNujaafs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ikGMA87L9J93TIXiIe0yCUd0qBkaV+WwFREWVU+c1techuGz/GUF7n+0hSYPBhMBv
	 kPRcfSSaIPfcVYnL+vmWKba1JZaMHBruoYTB7GyQ85NuIm7MmDJJ8Pn6qTguN2PmT9
	 FR392abZC/4TtTNhDytVgbQkbGgff5LONl1AkJV0yqJDUNEgDbcZlwBSxFClqFNAny
	 a24rvPnL5dUEaRBQ2EpQs9uLLtVLhNu0RUk5myGcAaboTeQjL5b8i9ZmIHOM6xAX8v
	 nVBXCs6ezXXo4eK18XlJaV8YVGDpNhdhzNW8k0m4Mc/q3JruGwwcwxVsvpmgANmEaZ
	 x8ZreFZENC0Dg==
From: Sasha Levin <sashal@kernel.org>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Huacai Chen <chenhuacai@loongson.cn>,
	chenhuacai@kernel.org,
	loongarch@lists.linux.dev,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] LoongArch: Set NX compat flag in PE/COFF efi header
Date: Wed, 23 Dec 2026 07:39:08 -0500
Message-ID: <20261223123908.1590972-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <14d4ca04-3ecc-41f9-bbf3-93a6331f343f@canonical.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-77-sashal@kernel.org> <14d4ca04-3ecc-41f9-bbf3-93a6331f343f@canonical.com>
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

On Mon, Dec 21, 2026 at 08:16:25PM +0100, Heinrich Schuchardt wrote:
>Until then we should not backport this patch.

Dropped, thanks.

-- 
Thanks,
Sasha
