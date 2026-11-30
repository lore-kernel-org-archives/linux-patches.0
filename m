Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030217;
	b=2nX03Me8Cjtm7HeeJdFuf7rEPSLyWb3yVc9S49X+9dzFYk1N0G5AV4ltvYRyEmHIUjND
	 mJjk+Rj151eEp8RltmCsvpLshmJWJwjA3bYwYw/WW7koDCYG5YNH5rZ4rfan1NpBfS2se
	 P0Lx//FRXS471kYHRgk6+8b21wBdr/YZ0La+ruQhjJ1bXZz4TFPjpQNwlaKHEpeAlG4eG
	 UggesppBoyEXyj1PLJefST0v1FN7GQ2Ly7GU7hZy31zB9/egIAZWdYR2Z4S+ll2uDLxnL
	 HU57eizGBscmuqe96ixUoDoTtkcGl8PeQF6wmBYx9FuKTGwo0NXAsE1Pk1EB36ZyWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jb1mFQOZdBDwGsHnKQm95MnxVROYDyk9hAJwPc+nf0E=;
	b=SreFBahCI0S19GW9hiJDhSzBZZYuhhoADIGpr1W2ZJD1xeth5pgJDYqlK/9ZWBJlc0RL
	 XcZB6wIzMddtQ1vm2BaH2boZLCWad3jbS2afij0rkpXpOVuPeKYMqop+Jrf4zFZvUeteX
	 MXxxJ/kHyJfLrwtsFFee85WwpiIU+NBTRzRzuNYcK6TNKHBW4oc4lgH/3DOf8TLNRCBVh
	 ZyrjXso3DcpQGoddN4ynLmLGGsdm9qBZh/MD0XtMREYtoe5ot6o8rzfChVkWOC929UJKR
	 aXeXHN9UEY2kUMtKJ+Xd88NJoTzo29nbRTOj39ZKWBT6VmvSUitzWndSHIkCjCtPdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTUJ7iLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8DF606A31C;
	Mon, 30 Nov 2026 09:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTUJ7iLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF631F00898;
	Mon, 30 Nov 2026 09:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030216;
	bh=jb1mFQOZdBDwGsHnKQm95MnxVROYDyk9hAJwPc+nf0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTUJ7iLF+rbIk0i3qPhLvAmf3udMWzCD80P59nBiAnDG0cYc/O0iFTMPB+TpbxdUM
	 dh0vBrqVvvEO7ftBMgGoIWGXwu9wp7clEHC3gKVzB80V3EnuMnq9ABwLEIp65lzw0q
	 NJbXilYto4QV5GUsFjB75Ne8Fw+8cVOC1Jqktih7B/QtMTEmKyM4gqkjwAEa+EAwnV
	 pBuK795TzzFOJdVMTRQx9bvVFBU99mCUlX5FyoFZ2bEGgrC8iBKQpCUVuVKssgypPW
	 eruFpZmswCWzVcKbXm0r4A+mPubGPXXFveTrT5re24FpCDp1i95D2moErOpotej3p+
	 RaWtItwc4pqbA==
From: Geert Uytterhoeven <geert@kernel.org>
To: gregkh@linuxfoundation.org
Cc: david.laight.linux@gmail.com,
	patches@lists.linux.dev,
	sashal@kernel.org,
	stable@vger.kernel.org,
	tglx@kernel.org,
	thomas.weissschuh@linutronix.de,
	zhanxusheng@xiaomi.com,
	glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH 7.3 1970/2651] vdso/math64: Add and use __iter_div64_u64_rem()
Date: Mon, 30 Nov 2026 10:16:52 +0100
Message-ID: <20261130091652.1797360-1-geert@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261118150357.389641189@linuxfoundation.org>
References: <20261118150357.389641189@linuxfoundation.org>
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

	Hi Greg,

On Wed, 18 Nov 2026 15:53:30, Greg Kroah-Hartman wrote:
> 7.3-stable review patch.  If anyone has any objections, please let me know.

As reported by Adrian[1], this fails to build on m68k.

> ------------------
> 
> From: Zhan Xusheng <zhanxusheng1024@gmail.com>
> 
> [ Upstream commit dcd65074e2c593a06bed36178bba6d49d6b6883c ]
> 
> The vDSO basetimes for CLOCK_MONOTONIC and CLOCK_BOOTTIME are stored in
> the scaled nanoseconds of tkr_mono, so normalising them requires a
> division by NSEC_PER_SEC << shift.  That divisor does not fit the u32
> parameter of __iter_div_u64_rem(), so update_vdso_time_data() open-codes
> the same iterative division twice.
> 
> Repeated subtraction is the appropriate form at these two sites because
> the quotient never exceeds one.  accumulate_nsecs_to_secs() keeps
> xtime_nsec below one scaled second, and the offset added to it is a
> normalised timespec64 fraction, so the dividend stays below twice the
> divisor.  That bound holds on every architecture, which matters more here
> than the cost of a division on any particular one.
> 
> Add __iter_div64_u64_rem(), the u64-divisor counterpart of
> __iter_div_u64_rem(), and use it at both sites.  Return the quotient as a
> u32 for consistency with the u32-divisor variant; the bound above leaves
> no use for a wider type.
> 
> Store the remainder directly into the basetime, as the coarse clocks
> already do.  The CLOCK_BOOTTIME copy of the CLOCK_MONOTONIC values then
> takes both fields from the same place.
> 
> Folding the two open-coded loops into one inlined helper removes 16 bytes
> of vsyscall.o text on x86-64 with gcc 13.
> 
> No functional change.
> 
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> Reviewed-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
> Link: https://patch.msgid.link/20261002153104.1347978-3-zhanxusheng@xiaomi.com
> Stable-dep-of: 8d17190fae2c ("vdso/vsyscall: Keep the CLOCK_AUX base scaled")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  include/vdso/math64.h  | 20 ++++++++++++++++++++
>  kernel/time/vsyscall.c | 16 +++++-----------
>  2 files changed, 25 insertions(+), 11 deletions(-)
> 
> diff --git a/include/vdso/math64.h b/include/vdso/math64.h
> index 22ae212f8b28f..2ef4905585c59 100644
> --- a/include/vdso/math64.h
> +++ b/include/vdso/math64.h
> @@ -21,6 +21,26 @@ __iter_div_u64_rem(u64 dividend, u32 divisor, u64 *remainder)
>  	return ret;
>  }
>  
> +static __always_inline u32 __iter_div64_u64_rem(u64 dividend, u64 divisor, u64 *remainder)
> +{
> +	u32 ret = 0;
> +
> +	while (dividend >= divisor) {
> +		/*
> +		 * Prevent the compiler from optimising this loop into a
> +		 * modulo operation.
> +		 */
> +		OPTIMIZER_HIDE_VAR(dividend);

OPTIMIZER_HIDE_VAR() needs #include <linux/compiler.h>, which was added
in commit c1b910b270fee893 ("vdso/math64: Use OPTIMIZER_HIDE_VAR() in
__iter_div_u64_rem()"), and thus should be backported, too.

> +
> +		dividend -= divisor;
> +		ret++;
> +	}
> +
> +	*remainder = dividend;
> +
> +	return ret;
> +}
> +
>  #if defined(CONFIG_ARCH_SUPPORTS_INT128) && defined(__SIZEOF_INT128__)
 
[1] https://lore.kernel.org/a5bdf3c4028c57da8bce4cd3312f5e9e0a51227c.camel@physik.fu-berlin.de/

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
