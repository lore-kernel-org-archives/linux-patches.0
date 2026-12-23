Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029548;
	b=mfBFHXyz6QULpOvLbpxPXRUXf69bf8fjqkCVnT7uUBl/KDorjl4Ea2/zW+V08QS1m+oM
	 +SpI83aMsO+ujhdMFf5v4AzPm0Iy9Z0iI/qqYCR9KoXrQ8PV+6Wq27haN4/EHwQjPQ6Uz
	 ldXjzDvTTuWB2LuCFp6XMv1kOd1uamXyKeEDnJo55psUOXuYF2f5oexMnVga63QBBa6jk
	 p8PXfUOSU0FDxEVRErtKV9holcQ78EbLTVYjxJa8ZH7gepPXakps5QfAGxbixzEZS4rhS
	 FboRD6tbtNHS/aA08MAPc+nVEUIKtFKAkkO1QserNI9+SDWB0COcWVyD+8WFjY4VNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0G34sAtdZdEYhYhC8JAmegHF7cBtKP1NYgvanv2l2Nw=;
	b=TYggENDOFuLqZMH/nCm0QNTqmvOf9UFU+frUQn7AYLkt9jM0kYAUlStfjNZ/s0ZVLD1N
	 9G+hmFG0vucycjKYBZaYotERnohlNWt8IusAlA0ZnJnx1F+4hwreG8/yGsHJ6stkxQBAo
	 wxL9JUl2GNRWHWiW5btUdKyv2eAzpzFL691oP6N0pyOgl4GBr3BWDl5VN19TDe4XkxDZ0
	 sQVBc6iImNaTnTk7qbEH8JmdFz14FO3i0sO7vaVd42CENTkXm9DoGd7EV1HPCZbI51xX0
	 D40GTaNp/DQuYupyTKDpXtZQv8ajxHv+nhHTon3i6UZUrVztTHD31Nx2uRfLNQwM2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIM0k8Vo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FD7606A69C;
	Wed, 23 Dec 2026 12:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIM0k8Vo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C791F000D9;
	Wed, 23 Dec 2026 12:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029547;
	bh=0G34sAtdZdEYhYhC8JAmegHF7cBtKP1NYgvanv2l2Nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VIM0k8VoFtVCKrnyTNWuANvEuE5r21AYb+sxyvEx2AmUg73uyL5cg7g6Ge2WXcPeT
	 Zig5kTGoJbLWTpdWplHSqKa+mcAWlUlNBH8pDk+D9kYylWuIR9EOO+VYa3k+791MPN
	 kT6QdZF5zs6oHgg1P7vfcSelv7CFN3buVJ5HRxKdZmTMkLb8o5XC7gAQjUU2yMueJm
	 Lq50fqBSU4aKwS0+LdxgbdwHgEtToGIBJIFBuqqOMMDmpXYhNtDmPCvKQoZpzWT6/w
	 GP1u5ej4LDqIExPfz6BClMi0FwFRLWczLVgUu7RH7d4yfBgRzzebYd4r7lJeGuxrje
	 UlMSObbxXGjlQ==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Manuel Ebner <manuelebnerli@mailbox.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	usbb2k-api-dev@nongnu.org,
	linux-input@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording, quotation and typo
Date: Wed, 23 Dec 2026 07:39:05 -0500
Message-ID: <20261223123905.1590714-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-359-sashal@kernel.org> <aylspqP1QxkJMR3d@google.com>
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

On Mon, Dec 21, 2026 at 10:18:17AM -0800, Dmitry Torokhov wrote:
>Sasha, you may pull whatever you want into stable trees you run, but can
>I be please left out and not CC-ed on this crap? It is not good for my
>blood pressure.

Dropped, and sorry about that. drivers/input is already on our ignore list,
but this one came in through Documentation/input.

-- 
Thanks,
Sasha
