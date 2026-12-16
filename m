Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439922;
	b=KsYFnyHEbD3GyQqwM3MIbpTF5tlIWff4A74JVB/RRduclWpBWd0KnOHyxLwZwSDET4SC
	 SSMT6WFrox+0tbPUsC065AIIFtOvCVAVs0+/R0etKIdq6cAf6cYjDAbikzvI6Ld8kpUjR
	 1g8Yp+YD/+vJtsBBmGxWOghaAJ4lzDNpJknZ1KeIIhCgVOSGv4T7mBrvQD1+D8YT6Vqg+
	 +sviLzC5y7sHvkbXK+kT7oEULbahl9TJF4tUCbcgrMQ8lDULhxPPRWux4juJs4D9dOtiD
	 G8pog5LnjIsPkxfWCkD/u3gA+YIoaw8nlL4VxxE27OnasSq5aciYYq+44wmrRgnUYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9MZmn9e3trKefqJXH+zf5avsZwt9OyDToKv1nG4vVQI=;
	b=oKgf6yq4HqUsGkF/IS6Oo+Rasck8f9vDdMFQTPrsYVDH9MRlTS6zv5CHAU5+Rhd7/7X7
	 34LGU/tYSwZQR6YarMPYpaT0QHdSxDt39iY9dpSb8wyRemeXAng+4reyxpQDAr5wfTap1
	 V8QBWtAEQqd7uqiHuDLcNF+pcVSyZD+aBYXnYy4pGSNw5Ne6xcaaH2C5ERoLpjsusp35k
	 M3IJO6PQbg5zRvbhRtPaM9Mpm2KmhK66LdlJQfcXGaPXkunGhvHYtSPBrNb4iExLvDHSb
	 fUiJm4tqt/PBnYuh8oXRgm8u+GozW7tg4A30M/EjG7tlYXirpmMV5Lqcg//qfbxgWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDa5Ep3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9A4606A31D;
	Wed, 16 Dec 2026 16:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDa5Ep3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A7D1F00936;
	Wed, 16 Dec 2026 16:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439922;
	bh=9MZmn9e3trKefqJXH+zf5avsZwt9OyDToKv1nG4vVQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IDa5Ep3ARCJ+vOCDxVmJHFzqZ1LPfeUulFX6xu2VAijVqG/9Aa3u0Xo/v0uTrgdUV
	 xUEQdP/OT2MCKvN6eQrvyTVjy++JUYrS/Vxz091bcIYe3G+YBO/w2oB6SFM1maYpY7
	 Ut4XkXcqIYXLRNIHmibkEOMyGWy+P46pmjg2fNIBSwvX9iWGiLxGDZGnrjfPZoiB2X
	 /0efwh9DzGr2914hgbFqU508eLQQT6Ivj/Uk0SrdhkKlMSb2Y8FbagkEZxnPc0tNcj
	 nkBAqdyrK3MDjy5fxCT/qA+M8TPqnRE+fphpvUj7WiIIuyzo/e3JFmLp2+vb7EIkGn
	 9mMrsySe7DUVA==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: aliceryhl@google.com,
	patches@lists.linux.dev,
	sashiko-bot@kernel.org,
	stable@kernel.org,
	stable@vger.kernel.org,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>
Subject: Re: [PATCH 6.18 400/986] rust_binder: validate handle in get_node_info_from_ref()
Date: Wed, 16 Dec 2026 17:51:49 +0100
Message-ID: <20261216165149.20082-1-ojeda@kernel.org>
In-Reply-To: <20261216145338.759917526@linuxfoundation.org>
References: <20261216145338.759917526@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 15:44:19 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> +            if node_ref.get_count().0 == 0 {
> +                binder_debug!(UserError, "tried to use weak ref as strong ref");
> +                return Err(EINVAL);
> +            }


This causes:

    error: cannot find macro `binder_debug` in this scope
        --> drivers/android/binder/process.rs:1176:17
         |
    1176 |                 binder_debug!(UserError, "tried to use weak ref as strong ref");
         |                 ^^^^^^^^^^^^

The macro was added in:

  2847d9ab088b ("rust_binder: Add dynamic debug logging mask")

which is not in 6.18.y, and which in turn needs:

    0e62e4f3e56c ("rust: add `impl_flags!` macro for defining common bitflag operations")

In 6.18.y the driver uses `pr_*!`, so I would just do e.g.

      -                binder_debug!(UserError, "tried to use weak ref as strong ref");
      +                pr_warn!("tried to use weak ref as strong ref\n");

With that, it builds for me.

Cc: Arve Hjønnevåg <arve@android.com>
Cc: Todd Kjos <tkjos@android.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Carlos Llamas <cmllamas@google.com>
Cc: Alice Ryhl <aliceryhl@google.com>

I hope that helps!

Cheers,
Miguel
