Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240924;
	b=rc7V94kxnWTXB96KQ11jSFlFDQ/WdOo2mCq0QQ9vtQ3CIlHxoeqi6GvX3jpHuRbDK6wQ
	 nWhaIHGxICr35QbnS4m0MEtobi8HbDp6JfbUv8yvQl5pVHz2gavZlna/CfPFTav9pHStg
	 fKD4916Nx2r7z3FFIISdtgiTCbsscxq+B7bPShtA7MN5bbLOXACrIC5hSn9U5XE5zIFTQ
	 /6BrA4S+G53rBtw4DmhYmqx8og/VvitIKuMmPj9TfljpwqHQPnyGUXjHNhwuN5JmqJR2n
	 TOvOv0uscleIDTCEKD3H9oqvxpUfRJqlXTtTxlAjQRnYjJ4hNBkJW1Deb62iPKGGBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
	b=ThvJ/M2iD7Ryqn8bWxygy2ZOJhOHJEvzyQeQeXd9tiQ0lp4L8wcwkh9RxvSzCUdHe5y6
	 tStt5f/6oJDkgmwyPgVY7/C8TG1wWKbR709XdVHwgpbeKUHDo97i/yzlssSZVx9NfWd5C
	 jIMPAmRGBVVrd4zKH0Gmg2elfhycj7DmOzie2urqM0g33C+v19H6G+IDthSe0j4GnurB3
	 msv6TqJvxSvxs284Pji/nMxaJCZt/X/EET1yMmwjyAfFajwsCLPMnVLl4gc+4nqR6SiUr
	 9q9XOQPR2egDAr4DgXsE/VNGcAoxl3twJ0oFCr/cuEZ2po4pFRbn3ocYQNEzIxN0lQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfTM15ti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C14606A32F
	for <patches@lists.linux.dev>; Wed,  2 Dec 2026 19:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C14606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfTM15ti
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Itt2O1553970
	for <patches@lists.linux.dev>; Wed, 2 Dec 2026 19:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=; b=jYYq1S3GRZHefD5/
	9yzh2DXZhF2f76im/kCz98FBsJ3ARrjJmtNWZbKtsIwnTr7kA/ybgQI/sf4bk45I
	d9h9z55dVmvOD1mR7BJupEaRm8wnU4bUr0gYCYine3aFuqZDeI4Gq/sHtemRHodP
	FGD4WIkEeRAqhYqUBFRPpAuHngvBZsJzp7gcL4XlTlOL9Tyo+kgWoLmZmWFPqqEM
	aRuhbZvHAAJfM8bBObaEWUb9+mXLDt0VPp8eyyWksRHl4PKblUI/IeiaJ5DTXYnq
	1ClPOZQDbkWaTX74W5F5/WmGq63KD6tvfYT+LvY5qXSj3odf56fOVIeaPHPAT0d7
	+ZLVeQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjt4pe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 02 Dec 2026 19:48:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so15265275eec.1
        for <patches@lists.linux.dev>; Wed, 02 Dec 2026 11:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240923; x=1796845723; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=jfTM15tiW+0jWDjaA67oGX97S3gA/RKBW8A6zuyHPrPRTZYxVppAfHu/eeOQjJvhKC
         kDNv14swl6liMM4pjuFI7IAS6mVnxkZFTfDegsOxgEDfftgV9gccwl/GHuREPm2aQ6Ra
         8haY3oHi+x8HLzir5ijna+B9nRRjVWK9D/rRe4yNd3DHNfzTFU4418TCmsIUfN9pTDCk
         QoSbvIpnwcud4iBW3gqfJzfviCr3Us/ASnfNYCkLI2dVxEXbfTVdQ8MbGFg/wkrtnZrk
         Tf/I8Cx5Rk1OpRNlW4OeUbUuy+EmWm702fRgwQcu6wVtqCSF/qkNsAXXO7aBAHcCfXgu
         WvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240923; x=1796845723;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=PtbsfKqbvzFtAozZSC/FRv4t0AcZcOgAc5FX9w/ujC/3YPp1MRFNKOl+lLgfzS3/K5
         BkL3fYopVuv2pJGUFZv2/8Z06sQjvqR7tjGUXzv+W7o0uXOrAy13pMjeFzqlzJbv0jUA
         ysxperdgx2NmC4VCmdQDUFzVAkbw/7McYp2xUCdVwTrZ7ZHhA4T3ExTAJz4N7XINX5jQ
         rXmpoz3cwQdNwYOg0P5LRC/zR6quijEtOIs9d5UkR2tYi5ui1Xnrsp5wgJdghMRx2M+4
         D0/YPd45VTHNyl6OjoX1Jd3wQdwqiikconDvGpgNwEXVhUOexOUJ65gToGP822g5Jp8S
         sk4w==
X-Forwarded-Encrypted: i=1; AL+hErFiQMNIMqjJhgDR32slCRTglBiQFeXjYezHlDBBsji0+641Fi4HaVhQf+akGlEGeX53pOcDaohr@lists.linux.dev
X-Gm-Message-State: APuU4Z/vfbwaVZhsUvkoXhPLH7JQ3eDSCmynq5dubt2MuYclyKGmeQD6
	CMi4mliINUNnYk/rwCKLGzMAT1nSJLhI0lIYXKQ0CfIfzQS6olVPqrENFafYY5zSk2cMfr6mV0R
	lShcAwi751dSSSnhlEgLbxEUwZ4USbSgM/bG6KTDIPuJysXM4riEGWxMn0xIj
X-Gm-Gg: AZFdTZdJm2zRxsEUkdi8TSbIgD+iw22Ve4khHzpBWnEJ6WokDRRFPkB4MkVLHZtr+ks
	xNMxxkzT8F+vz3xXyOENyEKl1Q9y2zj8P8xTQY7Dy9qahqmTyyyAUnjfsduelNBQCVPpdYhp9yt
	Nvdc6TWYurgHXKkSDv/Z13fNTUb5+ufK8tmqp/hJmwgZ8TJyyC4x1wu5dELylftiKzHiX3mIfgT
	w1+xbea0oh/vEIjsyWtLrRFg5zfEC8GhhCJO18drPaKnR4TQE481M7e3A1P9Lu0GN8XKCAuFFi0
	pNPBg4ocJujI5GMRlYrCNtQb7D4QaHyA3Bxd23TdgD3IGT5gV3A7uBIGvQ2jPgpt0P9jI63qGih
	eyLG8o3dtQYG0EG9o8cVrK0OdP47tNOjkuIwP5b5JrnwlfQRF/ooGMOPyY4p5rYrDot+x24/u20
	6od3wKZ04RgOO4MpTNl4LcMCN+VAc=
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823169eec.13.1796240922805;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823124eec.13.1796240922096;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm83117845eec.17.2026.12.02.11.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:48:41 -0800 (PST)
Date: Wed, 2 Dec 2026 11:48:37 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 03/11] efi/libstub: Have efi_kaslr_relocate_kernel()
 handle extra_size
Message-ID: <20261202114837.00004961@oss.qualcomm.com>
In-Reply-To: <3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: D7HZ6_TwPPKQ0-a6FYhhdOi2HLHyDVgC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX2FcCJgCk4EPp
 Z8m2YSFlTmJNUAvgnHiwBkorrl1YokL5klHsAha+ZnhukDoKpRhYr41FR1Vxr0nty9V+bxxR7Fn
 LnFAxY4r1fFBQoAg5GGpK2CE9L933VQ=
X-Proofpoint-GUID: D7HZ6_TwPPKQ0-a6FYhhdOi2HLHyDVgC
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10761b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=Jw3Q2Ysju7ncA0wcSGUA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX3UdEiuPBFsRJ
 5mMTKSvXvvSIWIWZqbNN5YGl19iIYeEJTsx2xqa8Q4IcgdhoYawxTJI52rx2S1PjwMQY353JJeD
 mBJP6aDvTqkHWxEXwgBmNYMX+Vl/FDEQG6NLDFAgHLHBwOrsZ4S8+ybUF6w3DHiPVImUKP21uE9
 QZig/9HUswTYdbPOjTCFSSijh34jmTEZrwNmSwsyj5U8mfmJve2szJKB65d1UfyfOjXOwUPRVqN
 0glL0seTp1bOCEEPcSLaRBSlCiPnANBRVSieqt5HO2fN/P6xC0umw1Ul/ahUHOmm3uEWcaksMPF
 1GtoJ/uzY9WHG7xxHRnV/oFVTxmwuGarbFRttLdNxXAPym+lbrRLFQWGTFWwLVf5rq9rEdD1lkK
 rBxgwtDK8fKcQtLDKXD/tKYOsv9IXD26QUNiiUm1MK/2AWTGQwSK16X5hhyBv7jTwS3QoP7b2mu
 qUjcyxzDFE/oLQW/nog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020078

On Fri, 20 Nov 2026 13:51:56 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> extra_size is additional memory required that must be immediately after
> the image.
> 
> There are three possibilities here, each a little different:
> - relocating for kaslr, just request extra_size like the zboot flow does
>   when allocating the random placement from EFI
> - in place, attempt to allocate from EFI precisely after Image to
>   confirm nothing weird is there, failing that
> - like any other error with the in place EFI location allocate
>   non-randomly with extra_size included
> 
> Adjust things to use a kernel_allocsize which is >= the memsize computed
> from the image_info.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Comment on patch 2 follows through.  Assuming you'll either resolve
that or convince me otherwise,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

