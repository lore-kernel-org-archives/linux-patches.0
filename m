Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572426;
	b=ynYE23aeVi3xQIkYTuoBH/s6ebV1DPQNVoaJT/vLq8Hi0z1iDJfxYLkL71/t00W/fThi
	 qfn/f3NOqhKHZ7wXWG1KGTRHJpRJYdTSN/7tLc/Wf+8EGkDKQFTNPqlfjiPLq07E2Mmk5
	 clxOFvV+ZlmipoHi7LZ/bKyTxFBXu8srT/31zD8+7FYtds+VHsSofVAKey2NiYn1AMa0g
	 4/cetbnVW2X0X0adP5UrgLnjEm9QgzPHX0qu242nbB7r6rDjc4nDvDf1RUsU+AqAQPV0t
	 hhdeP2NzU6bJrPemlgCL4KQqTzIZti5QziHU1C7c3aLkok+bcm9dRCHLTDRXCvlx5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572426;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6MbAzCA2RnC6mAgFbzG8XUmWIA6QzFR7rKP1enmG5lg=;
	b=ag5DfBtModifXOWpBJwlBHXKti2m7NiGLQ4YcnjMF1jZAxEh/GybgQcxaTDM8jYBWt2s
	 dcLHiu4r60ZX5+xamQROWHu4Wyd9DXv5iaBWZSSLVnweTRgPIJpAiq1XTHu55kPUr8Ssm
	 NrvJIGLCdabfQFRb762tLzDB/gVNgVOa4KHQCOnH9Ay42iGEKjQ5g8acY7ViStYK4d9gp
	 tNteFBhVCvol4YfoR99IIMTsoeefPir1k2O1gfLuhbfrjyBi7FdevmF9/RXdh8PgFT0iN
	 JB24dQJ/VoY/CW+uuYFPDho5JP9XtvNlHSlJ9J9FPlme0ZMtxnN9KKn4mxoDy1J+rog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+99sW5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB47606A31D;
	Fri, 18 Dec 2026 05:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+99sW5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4032B1F000D9;
	Fri, 18 Dec 2026 05:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572425;
	bh=6MbAzCA2RnC6mAgFbzG8XUmWIA6QzFR7rKP1enmG5lg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L+99sW5LkwnvBIzOJlkUv7Tw88s9P4j21esPAk3IcXTL/q0BdMI71E/malkdZrgXk
	 m4BHn6vAulBueW+iN4mWNgD6bFn6fOinsuo9WaneCxT4xPO+avi7FrOUKtxn+fiwaW
	 BzijmdIlw0iM/2QFoHcdfF8bGI3z1ZjgtOIxVo63meIWdmhx+YhJmUprkBfJh+LOG/
	 CzNYu3asIM3tIdVN4MM0cTKH/uGzw5bV52DyO3xFuYqpvA+xEDMVGAs0nRpzYutwvL
	 6b3N+cSeojxvWrbyKOMSd7scHfooAEB0MSteCQOfQS5x1Vg3xxLIbCOf9pTlnS2ia+
	 uwUh60oiQ9HqA==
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
Subject: Re: [PATCH] kbuild: add Bash completion for more Rust targets and
 `CLIPPY`
From: Nathan Chancellor <nathan@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 linux-kbuild@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 patches@lists.linux.dev
In-Reply-To: <20261217223219.51177-1-ojeda@kernel.org>
References: <20261217223219.51177-1-ojeda@kernel.org>
Date: Thu, 17 Dec 2026 22:40:17 -0700
Message-Id: <179757241785.2882854.4472647640818740763.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=647; i=nathan@kernel.org;
 h=from:subject:message-id; bh=AP2JECiqPdUun4dHq33xynxRsQbnfulmC2l5Gonk6Sw=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqx508j27lav5tHezMsIGRzeXyqsDElUpJ6mG3NdaXH
 As8cF+po5SFQYyLQVZMkaX6sepxQ8M5ZxlvnJoEM4eVCWQIAxenAEwk0p/hf6gKc9Mq1+SydSXB
 Hzb2yb/QE27iq+58r/TtYEn7j5WeXxkZzp+KK3x2dWMnp3o9T+pyl7vKV1VVhSrZNjgd1w2pitF
 nBgA=
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On 2026-12-17 23:32 +0100, Miguel Ojeda wrote:
> Add `rustdoc`, `rusttest` and `rust-analyzer` to the Bash completion
> script so that `make rust<TAB><TAB>` lists all six named Rust targets
> shown by `make help`.
> 
> Also complete `CLIPPY=` like `KBUILD_CLIPPY=`. The script already
> completes the value of both variables to `1`.
> 
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

Acked-by: Nathan Chancellor <nathan@kernel.org>

If you want to take it via Rust. If you want us to take it via Kbuild,
we can (if Nicolas is not picking up 7.5 material anymore, I'll grab it
for 7.6 when 7.5-rc1 is out).

-- 
Cheers,
Nathan

