Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660685;
	b=eLPfpIZxggkS2E4e9kzwK0TQQ+Bt0nShLvl+QzsyQhr/WoP6HwsDzzfqrL5mnJMlewHQ
	 jF4ST1bAUcXrUiqwL9bpbe7ei7HzLiGHbgg14+nKJfIx1NhdM9lKCJzQVQeUgMt7lIrt2
	 zOcobXLti5iRfpESu8GquwRRwk5DkaWL0hgRSEdZNYc08/SpDFN9BljsEossBDUj7qy68
	 7LxMliby0vtBPisxjQBPHhU9yFzlZnmT1LmojRX3hstkodyB2vGyNJ5sezI8gWVrB1rix
	 89+hGP7nVIthN3yhxqC64XScoEmXDt6zZNPu0P45/R9J5AZ4iokZzZCHX73szoYGQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660685;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=rcejy2A7eS7PzE8sKP2cxT77YnZUnl9qmhco2Logln0=;
	b=qg4nquCyp6uVileIXPaRWYH7VHq4zrgNxBjC4n+GHO22Mm5DOTnHUsXlJwZuH0qyVcfR
	 Yx8+XD5dBDzP1OIROJ01CaHUUPWmoxuTX2ReAxHXfF14qbOzMKvk/nJTJnDrtPd62eCwd
	 p5qGd9IW49+gyE1FjIHM0xykxiW8UbZRXBfpnM7gbBlzeT7m7yR6eNvzNoIPDiB0fAgEs
	 mnD4gNhB6FQ3p/EONqYR/BrX5RrI3S1++VoVLjtevyPp8e9Y4B9yp934yCLWq05Z3mGHH
	 b0+IMG/5Z7tfgxKm936pOURJz0jwtgH1noNr9+u/Vh3l4AvtnmKd2t3+F0dhH5pdgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUsSXhgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764AA606A31F;
	Mon,  7 Dec 2026 16:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUsSXhgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22001F00A07;
	Mon,  7 Dec 2026 16:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660685;
	bh=rcejy2A7eS7PzE8sKP2cxT77YnZUnl9qmhco2Logln0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jUsSXhgwzkeL5fbqL15F2heOOWfVoTE+YSrKPtiM2S9pJKLfCAXXEmZVzOcN82ux3
	 ZAp7hsB9oODwM2VpKvYChyZCAMg99ucw0H9E3e0GjT1k64DZNPny0MxXSg/l5iY/IK
	 wRqnAnhc74B4GykMbvE/i9kO1xsWhKOUOTH+CgYlxEcjo9yDbXZWc8LOjDLdszr1X6
	 J0Ncb5/npFeadXfTVlp2vyaerPP04u/LyBjAEULocOqDYG6B8+NnQv332sW+l1O5Qq
	 xq5IgiIq1KGcZV2+nz73tH1hDh65AHFL30pZmThNeKHgSzw1yGP+z/ixBAPHS7Sq5j
	 l91Wk7GdRdXzQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 19C18198004A;
	Mon,  7 Dec 2026 11:24:42 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 11:24:42 -0500
X-ME-Sender: <xms:xd0Wa_cEW3JgaJSRdI7NLLplZf8-Jga0bC3_oGZqqvWpI2RekTwNpg>
    <xme:xd0WawDbeRjyoz-ry3l08HZvyeNh32mIOoi69723fTuUJ33OyCUVytewoyEEIjKk7
    ULM19bh0mEwcsT_ai8813C-PkMyfb-heYIskPmjHWL93sO5UzTXP46W>
X-ME-Proxy-Cause: dmFkZTFfhFdn+foDq7387+KR4SrMFW2B52rVQ4EJJsrmUIf/jcCOxaXzM83VPS3Qjwm8Yx
    Y4EY9+imCRq6oT6A6mi6xb07aqMZae/Gmq3lW8kyUABtk9zfSzL2886rTc4jiRL7V4umSS
    3d7P9x1+ESTj5FOF1DhDtKydeIIE8+tWnzcIi2kIPVOTSG5vskDgm3JMtkfci+cHWQ7iSw
    qNMT5novh1kixQHZTVC+J6FOZ8TUbIumvN/2VkaEQ66j+fjkpHrc3jOTa2lP69T1GcqkRW
    wbpFWz7cRMCU/3Qq7Lo/VVu4zzTQ8fd9KDvT8iRIjE9vrtELXq8+dXcdXTqy9yC8ZkjVGc
    Jkpv3BhhfnGjEVxzaEtQJFBxfj/fxPiNnvVJ5CwYWx7V7gWRBPBB+gleK7k+OOIuXo1luD
    puR2Zx26nuw7af+hPFOvJDIfhxSYibY0S+uUctVzUV8mevdSgK+39Eg26IKnGJ0i993ffT
    2H5zfyw0YlV+CQNElQFu5d1ddziN/hQZyUJqeGKzgmz63d516iLic3sgWLne78St88GQny
    fvBLgRO7bs8+PqBmo45xgsBK9vC0q3iUDINQkZnBW2wntD5KPQ/vWQXekyCHtegosUMazA
    9rY8VoKYKq9UZD+zDMJwk8wjDqklvO5hX4C+VMJlXCqkff6NmbhAwhg3YRhw
X-ME-Proxy: <xmx:yt0Wa2ywTvOvhrWwgvuc6nfq6K3RRoChl1FnQOMyeT-opob081OG_g>
    <xmx:yt0Wa3Y8NiCmt1QqSjVSGxXl4fMDZBn7D7sjQYVr9CRwp2DriotCeQ>
    <xmx:yt0Wa_nL4tFI7-q2H4-SVYSC3rcUafoPaom-Vkp5nO3v2fuGcvEIww>
    <xmx:yt0Wa0FwDBaz4lyz02_WivxfKjgLLcVd2J1PwBZWZr0iIRbfLLgWyg>
    <xmx:yt0Wa-iENadYO7_7vdWd_ORwa0qxlTj2qZCaqSPCWvtoibcjXm82EDlB>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7C589F80093; Mon,  7 Dec 2026 11:24:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 17:24:17 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Cameron" <jonathan.cameron@oss.qualcomm.com>
Cc: "Alexandre Ghiti" <alex@ghiti.fr>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Jonathan Corbet" <corbet@lwn.net>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Justin Stitt" <justinstitt@google.com>,
 linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
 llvm@lists.linux.dev, "Mark Rutland" <mark.rutland@arm.com>,
 "Bill Wendling" <morbo@google.com>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Paul Walmsley" <pjw@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Will Deacon" <will@kernel.org>,
 linux-integrity@vger.kernel.org, patches@lists.linux.dev,
 =?UTF-8?Q?Piotr_Kr=C3=B3l?= <piotr.krol@3mdeb.com>,
 "Ross Philipson" <ross.philipson@gmail.com>
Message-Id: <063dcdd0-8fec-49e6-b466-4b62532fca37@app.fastmail.com>
In-Reply-To: <20261207143130.GA17448@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
 <20261202114138.000076af@oss.qualcomm.com>
 <20261207143130.GA17448@nvidia.com>
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, 7 Dec 2026, at 15:31, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 11:41:38AM -0800, Jonathan Cameron wrote:
>> > +static void efi_kaslr_copy_kernel(unsigned long image_addr,
>> > +				  unsigned long *free_addr,
>> > +				  unsigned long *free_size,
>> > +				  const struct efi_image_info **image_info)
>> > +{
>> > +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
>> > +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
>> > +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
>> > +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
>> > +
>> > +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
>> > +	*free_addr = image_addr;
>> > +	*free_size = kernel_memsize;
>> 
>> This feels like it's in slightly the wrong place.  The allocation
>> was what made these necessary to free not the copy.
>
> I put it here to avoid duplication, the copy is mandatory because of
> the allocation, and image_addr/kernel_allocsize is always the size of
> the allocation.
>
> Probably the function name is just misleading, I called it copy_kernel
> but it is really 'finish full allocation'
>
>> Could we set those two just before calling this copy function?
>> Means duplicating these two lines which isn't ideal.
>
> Yes, and yes.
>
> I'd rather leave it than duplicate
>

For the next round, can we drop the logic that attempts to keep the Image
in place and allocate adjacent memory, and just relocate it in that case?

We can always bring it back later, but it is creating a mess in this area
that I would prefer to avoid if we can.

