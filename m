Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492266;
	b=GsYumIgzMySdrwsNlUiIyC+my07mM5Ys+SdYIb8RfPqaSZ5NG6OBdxUnEAgXRqbU7HQ3
	 eE98AeCtyG57xebzwGovOG7HSilBrnsZVGWm4wH46Ah+rk50xxy4ok2pr+o3DDhV763+8
	 ctRCd683SExXiQts47MLsbBuNIX8a9TJEyApDZIdXdEbigLDPlzfAdIabfRZr/gTqxHRs
	 c0dnkmqwuv1ugiZ9WdlWqj0lMGWGK2kDM4HQy7TqE8CZl4EE+tHWUuStuQVAITxLXm5Qb
	 L+UZLAnPGynCabPSNw9kLHnRPIRRYOVNTuZHkNbDSTvkI2+jSh4b7qBMehGomeGae6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CPwkLUfzb28j5HhSOeKjcQCD7/ZgSVBZgS3B9PcE1gw=;
	b=iImMwBXqPprYDBNUx5gKWHeRnffd6/Jdx/UW/UKgNhECj70eWoRigi4pOE2xCvT6Rudx
	 RVALF94GD2t+UcL07+nRjZjQE6GMwumTazHwhX6K35D7NWhhImkOlFL6sjA1ivr8JvNZq
	 enhVZLiR/dsnSosCN+IHnASgtfLRTg4KJZ426v9HLwSgYXTJbfu0pQZchHDNWDfAGiJ8t
	 QbVD8GvGj6RMdRNAXiDcPAUkLvwxkvqdxmS7hatFVOItveogJrW76GaDUpIEhTIA6LWSD
	 p2ZlyVgHKnxhP/lWh2NmOwCdMtbXdZefKV3ZhHQEAF8m0RIHVKDTBkJC/knjWAXzfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnbyZcuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78557606A32C;
	Thu, 17 Dec 2026 07:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnbyZcuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DCCB1F01564;
	Thu, 17 Dec 2026 07:24:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492266;
	bh=CPwkLUfzb28j5HhSOeKjcQCD7/ZgSVBZgS3B9PcE1gw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cnbyZcuWr0uv1IjM+5qAYSOPS7g39+GUT+ZsxqNgM4OmhIPgvb0zhjQ/PXh56qukD
	 KiFDjZajmzgPlc8hyN8fkcj5zXzl9tXDEeRm2a4LDRk/G6kB1tSX8n88CXhZ8wUQ2S
	 TvF28UlHU4Cihab2R/AikaOHXwL3CKaLhzp5t0wTh1bgPzZAvZdfN6uhlJaCkHlOW8
	 Ek0RuQ7j4uyr450RwXSIj1ZT4NSswUTjZbtJLDlMljPm1s38sWN0EjiFPa91CbpVhm
	 h76S2c9Qs+B1GQ8WNADQbBW7jPmTNEEsT1Ij82XyScq1p2jmXNg56eBbasz8TFR1Tz
	 JcJPw/C4N4zZQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: achill@achill.org,
	akpm@linux-foundation.org,
	broonie@kernel.org,
	conor@kernel.org,
	f.fainelli@gmail.com,
	hargar@microsoft.com,
	jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	lkft-triage@lists.linaro.org,
	patches@kernelci.org,
	patches@lists.linux.dev,
	pavel@nabladev.com,
	rwarsow@gmx.de,
	shuah@kernel.org,
	sr@sladewatkins.com,
	stable@vger.kernel.org,
	sudipm.mukherjee@gmail.com,
	torvalds@linux-foundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Date: Thu, 17 Dec 2026 08:24:14 +0100
Message-ID: <20261217072414.24810-1-ojeda@kernel.org>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:42:56 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
