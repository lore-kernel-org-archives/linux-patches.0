Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456440;
	b=ai029HMAkBqmrm/92ijLXSgEx0Y3zBgHK4EQsdgYn/MVnna+u8zp1hCWBXbCKdargYAi
	 RnycnNf0BiD2f7xw1+fZ3mKLoZU3nzgJ5ojUOLoX022X0E8OZ83lz5v6P0XgFLe3gRhwt
	 BIxOF0VMGzZ0LLZanBiqFCQvL8PmYFbb8wO0/uJ9SVLu8CYDotxnjnOcuag0u5yVZ/b8K
	 t1ODHAz+LfEriLRcwMRLeLVrWSpYz1GngIzKkE+2mX/T6ntPteblx9C9VogZBYsIIYc2p
	 f6shg2NybcvK2AWv1lKUNCI9pLCIJ3Nt6tGhOh3OnfzP7bgTrRGcrDKG37iJOWYId+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456440;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=TfmkS/hIxCM1AU6GWcnJHlXhLzw/+G1ISH2uE7JC9m4=;
	b=G1UQh6rIeQY0QNagCsAJfJwjcBFKb0SlItWuZk+slM+fqQaRH1hx3a+ouh6cjssjDZDI
	 pgzpmpQmEulmyKRZVM5Ie1BZKUaNRul0RmoNsLhWmPv+XpJ/EuwHSwq1XBegfUrQiiVn2
	 i2sCjT9kY/5KgwjE2uiSuZdlUH9/YjfWHcwsFLRx7SGOKs6Z5pHaO4ZVA9/D+EVxehc1O
	 dPWGYeC2pQJfHpDxnH4aSAc/7OSiEbWpphO6yZikydxkkYx143WH5sLZtPOunhQWo5QDG
	 6oXvxjlm2Lq64334o6pQ/Z7a2YT9c+U26MKu6lhFgWlZsmUiAuR6LYOC97wVAzM0CzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dja8Zx5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6484606A327;
	Wed, 16 Dec 2026 21:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dja8Zx5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D171F00936;
	Wed, 16 Dec 2026 21:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456440;
	bh=TfmkS/hIxCM1AU6GWcnJHlXhLzw/+G1ISH2uE7JC9m4=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=Dja8Zx5N8fCLH0rd4y00OOSMRVatZwNNooik7sylMVSNJH6RmVHi0DWiQFsEixR8Z
	 h0UwmCAReT8TzibExRFYZR3pc5/8VgzRysI6N7EzHc/9BqU7t4DI1Bn67HBG6X97c1
	 YeSua0PTnTJmql7vEgI60Di32yb3lIBNlKybTVgUvY1mKT/5PGMiYgG2JcIE2lXkn8
	 PyvMvvtvuxQFV5wAmUyzot6icGH/Z7ji/gOYqjWfLLzQ5P7TKU0Se/06eNdOF7yvD5
	 COGcszTCiosevbweqaZNzDBpKcMjhBVMhfZWDvo4oR46rKBz39r194uzNG9Hk+dgvn
	 1jOoGjtfYBGTg==
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 22:27:14 +0100
Message-Id: <DNMH4MMTL3GP.3I8DRY2DIWP24@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH] rust: device: fix `dead_code` expectation for
 `parent()`
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>,
 <driver-core@lists.linux.dev>, "Michal Wilczynski"
 <m.wilczynski@samsung.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>, "Zhi Wang" <zhiw@nvidia.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <patches@lists.linux.dev>,
 <stable@vger.kernel.org>
To: "Miguel Ojeda" <ojeda@kernel.org>
References: <20261216175714.22857-1-ojeda@kernel.org>
In-Reply-To: <20261216175714.22857-1-ojeda@kernel.org>

On Wed Dec 16, 2026 at 6:57 PM CET, Miguel Ojeda wrote:
> The alternative is a plain `allow`, but I think Danilo wanted to catch
> new users of this.

Yeah, there should usually be an explicit generically typed relationship wh=
en
bus or class code needs.

For instance, as currently implemented, PWM should use AsBusDevice. But
eventually PWM should be converted to accept lifetime annotated device reso=
urce
types.

With this - and when a class exposes its device type separately from its
registration type (like FWCTL) - we only need to compare the device passed =
into
the registration as a lifetime token with the parent of the registered clas=
s.

So for FWCTL (and other classes) I think we should introduce

	fn is_child_of(&self, parent: &Device) -> bool

instead.

I think PWM can be whitelisted for now, but the subsystem should be convert=
ed as
mentioned above.
