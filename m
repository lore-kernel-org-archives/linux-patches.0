Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202720;
	b=UGJxidrqG0h0uVoSdhyXZcj0duJ4Q/gMiomvaU7M6kRQR8GS+BBiZLgPY/H6Yd776zb3
	 SdbP9BvfqpoGQw9zlzi1LtmQs+5IuLV2I+5ctNMuTqRXU+jk/ZXk1wo1PRHRh02t00L/j
	 e4BIxTKjfG20GlbwWaUQRvMtpHKInWNz+U5TfdxBCdgY9PyE2ZzQDLIdrTKb+VV+3TnbT
	 ugv8mm30+nQbITIdrbKYb23dQMrOYI3fxmkUDgFaXah7M4Iyct/Dye9KK1kHGHA5aD2ez
	 Eotx60rSqbRTfBOQjVylJkJ6g6CtjUO4YXxz7q1q6gs1SSIlZJzKGiOhO2xWj7wOLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202720;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1D2ESOHzlpJGDXUDsKaAj9nPgMT9qXckwXe6uJA4EIU=;
	b=23Fkg0xIZI2MtTUhWXqC2j5f/mj5X+jKNWTDWyzaeT/5zMI6oNdkEU45PDAzplBOLxhR
	 JFW7d7GPc5ruzSSTQaQktEn1LsJw6hJzB5Ev0H3QBq2rk0ZpCt+T2LoSszWLe88JGEyeP
	 8FZ6zO4hqriVWILH/lWdM20cGMQ+Pn8cdgZ1n0SJ00BnatCM6WcUU4RsO0HKEXG15LyFH
	 h0MbOMdJ2yFLCAM3ZOUVWkAlDJEKE0FaYYot3O1gJp9rTF3OWciKAmZgNoEW8EOrozbwm
	 57FgIpeCnSfNi29s83aP+jRU6SPbstu3nj2wtuYR0r+G9bbX/1ov1bdUAgx/GnyML9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvrTKRfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6A4606A338;
	Wed,  2 Dec 2026 09:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvrTKRfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26D91F000C1;
	Wed,  2 Dec 2026 09:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202720;
	bh=1D2ESOHzlpJGDXUDsKaAj9nPgMT9qXckwXe6uJA4EIU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mvrTKRfS5h5UonQmj1rXdFXreYjfsLU/l0Jyk2vXQlT/Jh74deJ0ovdbbS7N2w4Kh
	 1F9ZIJMpjRRpZJXGfQFJLoaOWoHfRqMq0zleeEqcA8utyiZmZe3WxTxosphgLRnq/b
	 z9uCZcSD4yLA2fWwOJPImVT1dYVTviIsNm5KQD9hcts/rqmZy+RqPLamt7CsLgKzn1
	 TAuQSwWAPpaby0dVchz0CXPEuAekXhzbyZMLAyxbhj/1ZPsxRs39NuZdySnwvPqdDh
	 T0tk1zyGAYdR0dqfoQbjrl6+/uyQC6Nnajgp1bNsKx1lJoU7iLqfKxrJj/2XSXPGtN
	 N6z63rO2jpw9w==
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org, patches@lists.linux.dev, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 linux-block@vger.kernel.org, netfs@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261130214518.505775-1-rdunlap@infradead.org>
References: <20261130214518.505775-1-rdunlap@infradead.org>
Subject: Re: [PATCH] iov_iter: fix bvecq documentation warnings
Message-Id: <20261202-kneipen-hierdurch-satzung-b767badd7532@brauner>
Date: Wed, 02 Dec 2026 10:11:55 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Mon, 30 Nov 2026 13:45:18 -0800, Randy Dunlap wrote:
> Use "@flags" to refer to the flags parameters. Avoid "*flags" since that
> causes warnings.
> 
> Clarify the Return: results for success or failure.
> 
> Fixes these warnings:
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:65: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:138: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:143: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:195: WARNING: Inline emphasis start-string without end-string. [docutils]
> 
> [...]

Applied to the vfs-7.5.netfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.netfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.netfs

[1/1] iov_iter: fix bvecq documentation warnings
      https://git.kernel.org/vfs/vfs/c/1dba15fc01ef

