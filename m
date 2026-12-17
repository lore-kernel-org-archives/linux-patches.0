Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546751;
	b=ZPAlCMuj99TLNsCKtg4fzOWEyFJWU3cAik3S558fDTtUxAAiZvI+l0+sZJXoLNPE+x9N
	 NUVcy8m2EyTh5SIZMsQc2Kduz2ejjrEmvESdUuI+hK8+RgZr/Hz7uZ1zir9Sk7gArzhR4
	 FM72Pyf6eaT3CO6CqPql1yLthSNVY/r1VvWUqRPc0v2Ye5i8BioQg3xpPNu6OD8Nkk2YN
	 DszdkkFgECjKO8HO6uFNJHrHo2WJ0sMFsUuICkpbfwL47WZYULqR/c4HHFdL+5epeKHdM
	 hc19PMNnoiIJMQD+X4wkf+iIIOhlrV6kSrAxzrFGX79oKQnzLlzvuKGH0A8/Im9CrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=twBYd1d2T9XOSX1c2duPskiczh1nl8HH+2N6whqwmsA=;
	b=JFf9T20Sihl9GNRgaAsLD3+oaTHTY3afADEBXNDB/iyUjEb+8WH5FCQhmiHgakDLeW52
	 XNDzmtL0B2l6nhDfDARakqGESWb6fdoQSCr7M9n2nAi/v37NQXTzfSIXdD9GHPwkfoVS3
	 wyvAIW47E3pMKljVQJkZ/DnBa5wK8mPdRX+2ZvinxV6871M/J64grKJFfkOVikI5BtByk
	 XqOpQFtD4aazMJgF1MgF6MpyLIj4qVbAjh5FL+k+BmbAFmyzCLdtAehVR7qVJ9OhMeEiz
	 fjjhyYs0aIqgiZ2qvdENiuYx65DkO7A9yVzirr7kjypVrso3J6f6hNQxsZpPBKO45Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIp0nQKy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC31606A31D;
	Thu, 17 Dec 2026 22:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIp0nQKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9265B1F000DA;
	Thu, 17 Dec 2026 22:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546750;
	bh=twBYd1d2T9XOSX1c2duPskiczh1nl8HH+2N6whqwmsA=;
	h=From:To:Cc:Subject:Date;
	b=nIp0nQKyeYwF/Se1691mW9Rq4jw4Q5ukq6EyJyzrnsgVJSYMtOOPsM+trIIriQNtu
	 NTpR+axxIRGVf2IWKtEuw0OOjvift9qDAIUD+ISAdMWxEInKlTbuyHFjYuHys9q0FE
	 HiHoZhUs3GGqJVjaUDqpxPoSuz+MpX+HGLr3uUQdufx+GFlMeurgQM5Q8Lqs/WJygd
	 tENwWo/cBhKMv3+C9r26HvNB9M/PB5GXKJ+wRmT0aA1bCKfi7bXQSKam6FxCO5eFl9
	 g8Ph9dtu1WNd2E6951bvSnAMVVOmxtPzAEdkoCSTGCY0CKHRiHyQEpIXdTkQkYh/jX
	 Z8dv00dTrDohQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: [PATCH] kbuild: add Bash completion for more Rust targets and `CLIPPY`
Date: Thu, 17 Dec 2026 23:32:19 +0100
Message-ID: <20261217223219.51177-1-ojeda@kernel.org>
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

Add `rustdoc`, `rusttest` and `rust-analyzer` to the Bash completion
script so that `make rust<TAB><TAB>` lists all six named Rust targets
shown by `make help`.

Also complete `CLIPPY=` like `KBUILD_CLIPPY=`. The script already
completes the value of both variables to `1`.

Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
---
 scripts/bash-completion/make | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/bash-completion/make b/scripts/bash-completion/make
index 42e8dcead25a..dde66fe65ad4 100644
--- a/scripts/bash-completion/make
+++ b/scripts/bash-completion/make
@@ -403,6 +403,7 @@ _make_for_kbuild ()
 		ARCH=
 		CROSS_COMPILE=
 		LLVM=
+		CLIPPY=
 		C= M= MO= O= V= W=
 		INSTALL{,_MOD,_HDR,_DTBS}_PATH=
 		KERNELRELEASE=
@@ -420,7 +421,7 @@ _make_for_kbuild ()
 		modules{,_prepare,_install,_sign}
 		vdso_install
 		tags TAGS cscope gtags
-		rust{available,fmt,fmtcheck}
+		rust{available,fmt,fmtcheck,doc,test,-analyzer}
 		kernel{version,release} image_name
 		kselftest{,-all,-install,-clean,-merge}
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

