Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584588;
	b=kRSZJIr+0e2Y1Z/6/Go+b0FqmcxM8GJPbTwMkHePaXpCrdMIQd2W88mVcI62EdoNhJAR
	 QSdPR1Ubas96qr21epcEfT6KcsGh6u+IMrDTD9oEFL19nfu9OW8MhXqOkvdY2vDHp+Lxh
	 SDCZRsshetOnnOLo++KLJIKe9O2aIp6ppk6ULAcnJ/s/jpoeMG2CyCIDfZrqHtq89NbBg
	 Y7ePUvhuvUagv1SczK1GJm1DWdiZ6Qnqxo0eo52NuJD/Ggl8iX7RiH8qMrXbL8FXzesrP
	 /peJ5GhSAXs6tqxYSLrYgp6Zi7SM2rVGenRRFB3aYZxUIzu4f/mMxZeHWNO4fR97eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584588;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-purgate:X-purgate:
	 X-pfmilter;
	bh=HJyKag896zoOllEPTIg1tl9eaZ5LzGc8m/ENpfDl7q0=;
	b=ItSva5CoigWJPzbXvk7qGk1VXGHbOBOz5+2cgxRkQQOZDgfT245t0mUeqA6+IC7N6Mge
	 JsfWTVjI4iiQTKxf8nfgjsgswSzIxJG236tu2wgasUnANW+8D3SfhYi8oP7Vhjhc01Nng
	 Yc5xYVhD1KjhlCqoD2oPq4gsqG4zfHTf2BED4tFZd4mUvXY+bPPGmKjf+RCwfGoyOL73/
	 /crq3FtjE9wG76QnCa2y+XQiwq9U7RuGXxxLJS3I+Onq1IXxKjb6zlzEjduiyCcjzENIr
	 MLB6Q1Vu+ewKpd/kLCgrRZcPVSC5ZmCjVcncLxjYaESnOIIg40KuhA7CoH3Z5yiLdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=TL6IsAJJ;
	arc=none smtp.remote-ip=212.42.244.120
Received: from mail.avm.de (mail.avm.de [212.42.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377FF606A32E
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 09:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=TL6IsAJJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1797584576; bh=BkdYHXUYhG+ka1oDMc3D+T0g53A6V4UHeVtlry3DFcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TL6IsAJJisVS8GruiR9az7eUXz0baPChTYGmVSmji4A3iKZ+U+jIzGHKTMHKSZKvV
	 n8enKMN5cirefC//yV0lmWawKcXC7xYF6hrarbVmgByDEQe7Jss0LvtLx4rllDkyHb
	 bdyEkX+3s11un5FDYwlQBJi3IeUWqRaCm0DNh589qODJ4Y4mn8QoPAuG3R3VxgrieT
	 b95Ia73DDSnwTjZ8Fc2YmIp6Hh/BR2fGdmfZXz9MgZhGPHWK4xi+HOtcN7Ta5gne7S
	 tSdOf5Zw6ifZr01svFkMxKiRp8/8QPbf0Omc0KthbKRjm5P9WK077S6rszeM4CrFPj
	 39HCBAus80xfw==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b24f6c0-1f95-7f0000032729-7f000001beda-1
	for <multiple-recipients>; Fri, 18 Dec 2026 10:02:56 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 10:02:56 +0100 (CET)
Date: Fri, 18 Dec 2026 10:02:56 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, linux-kbuild@vger.kernel.org,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH] kbuild: add Bash completion for more Rust targets and
 `CLIPPY`
Message-ID: <20261218-towering-uncovered-sponge-bc46e1@l-nschier-aarch64>
References: <20261217223219.51177-1-ojeda@kernel.org>
 <179757241785.2882854.4472647640818740763.b4-reply@b4>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179757241785.2882854.4472647640818740763.b4-reply@b4>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1797584576-EBDDC25F-0CA3D851/0/0
X-purgate-type: clean
X-purgate-size: 773
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-01  mail-id: 64F9AA059B  external: no

On Thu, Dec 17, 2026 at 10:40:17PM -0700, Nathan Chancellor wrote:
> On 2026-12-17 23:32 +0100, Miguel Ojeda wrote:
> > Add `rustdoc`, `rusttest` and `rust-analyzer` to the Bash completion
> > script so that `make rust<TAB><TAB>` lists all six named Rust targets
> > shown by `make help`.
> > 
> > Also complete `CLIPPY=` like `KBUILD_CLIPPY=`. The script already
> > completes the value of both variables to `1`.
> > 
> > Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
> 
> Acked-by: Nathan Chancellor <nathan@kernel.org>
> 
> If you want to take it via Rust. If you want us to take it via Kbuild,
> we can (if Nicolas is not picking up 7.5 material anymore, I'll grab it
> for 7.6 when 7.5-rc1 is out).

Reviewed-by: Nicolas Schier <n.schier@fritz.com>
