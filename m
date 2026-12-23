Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029552;
	b=oRFMQCzsD1x7P8wuCz9pHLpMQSQy+E7Gl1ZWaVZGWWpBComRa9y8WFQrEJD50Isjo90g
	 FXJCfLptJvSKRPy9Mf/cvWwRYA4sWS8uJlhzYt4OpUnn9AX5a3uuh+BEDgllqGshYce1R
	 aMaoyROOuetheGoYZC7RxjBT9w+YWfpH1pRYvphU5gJkSWOs72inlKQTv9KonCZWKcmGp
	 qzumLyDY1oRqrW6v1+VWDMf3CwYnL9MghP92tG5s4hOTLxrzDm7RgfWWExnm8r+izmQIx
	 1kMxkBD2p7UHtDuJR47G5I/WWHDhRGW/MUTFNlgVgrfOv5oxrjS1NeBwRGsfs0RPEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NCpVumuUM7UWY32jKvHrmZGFgLkw840ZwBuIEJB3i0k=;
	b=J7rzsJCJeEnrid72D5v0+i3eV1jS5y2NkA9d8rIROOuCvzmjAVwn+EDDCAbQ/exxD7R8
	 ziSHYkCyAAWrkgWKveQeWJGZQQnHEt/VIGZeUcWcDKdNy/D6eJ5kEalWHQu7oAQqaSuml
	 1V/6lDn0TQgiUDSWKN2WJXHHXhSr0H4o+1JD/7QKv2dnZGgPhCWyYBH0PpOzFtTTiVs7y
	 w1kdiMUxx4Jgon1IRuY1Wvbnjq7zjm3V7/CJoyvzFz86wZF+IPIxoBATVZTLS5t+IvdHo
	 JqK+26HujHvXAFNwMOBtfg/HqhIJc4nXNQR0XpNYX6wB+rJYg+hosXpsb7YMcnD5TtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEvcWZDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2F860A263F;
	Wed, 23 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEvcWZDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB6B1F00AF7;
	Wed, 23 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029552;
	bh=NCpVumuUM7UWY32jKvHrmZGFgLkw840ZwBuIEJB3i0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NEvcWZDL69wr57X7AxOzQSN2+xzURRYoCpGhddz/38UegM6iMgsJ7VqBbexAV+CXj
	 Hx+U1rc7xPpt7KqbCyhb9MoYHNgZajhsAj8eEfKMtzC+843XrOmq/TwEShHzjyS5P9
	 q9hNNmXHNILtmkApI806j24rJD6U8G5Q2ebeU32bA6M8vj1wmo5D0q1jL/ML4rrpX2
	 tyyWscDj6qIwRY5m9UPNBB+KpdSw855NvEt1LCYW7dqkJLRcoQsNnSL+/JcGQAfvv5
	 tYy+z4aZCW59MX6oIKDQjpa7RsPbYwX19DL0/o+/QEqWiGYpFPzxzjqr+3q4jmXMUp
	 QAaH8v8/hV8Ww==
From: Sasha Levin <sashal@kernel.org>
To: Denis Yakovlev <mfthesun@vivaldi.net>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org
Subject: Re: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on HONOR MagicBook Pro 16 2024
Date: Wed, 23 Dec 2026 07:39:10 -0500
Message-ID: <20261223123910.1591270-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221200857.70700-1-mfthesun@vivaldi.net>
References: <20261221171316.1184659-701-sashal@kernel.org> <20261221200857.70700-1-mfthesun@vivaldi.net>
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

On Mon, Dec 21, 2026 at 11:08:57PM +0300, Denis Yakovlev wrote:
>Please take 5cc1749b5f154 ("ALSA: hda/realtek: Drop unneeded DAC override for HONOR MagicBook Pro 16 2024") together with this backport. It drops the unneeded DAC override and corrects the speaker descriptions in the original commit.
>
>af53cdc10cdea is optional and only needed for headset microphone support.

Added both, thanks.

-- 
Thanks,
Sasha
