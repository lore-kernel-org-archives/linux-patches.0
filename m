Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240507;
	b=u2WevSUiHWyB9lm35BeO0RCULT2brsZIyg2BEQalqgYBSWo0qUsT5J+KqEkp5Ekbubnw
	 HFt5I158mdHYL5E89oy7DDydkrry8FE/qhdtEo6CcX/j58ClalAJWOaLRGENRZyFbJsiG
	 aGwaC5U+EGnRZND8lrszm3QDgTY5PMnpugpWYPJJrDXAw3b1J/ygmZCMW/bQjkcUeR6Pq
	 +KxULqSPq0O37kTauedB8onJcjDo9ly1yTulDRUf6+0olnnsPrghkqgWN1FrfaXvbrQB3
	 Q5/YxxBapeqUK5d7wcB+TAHxEwAHW9mTssmtbdk//pWGEcVjR4riDfSUGguGM221ZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
	b=zgtMK8lWJajdKB9KUm6H8x4UJKPvzTU7dV+7tC8WnqbgV5NxfXyEq4Y8gThhdlS1xzBE
	 Cspw8kcUOy3YCdfCztXyBK3Dk7+0QxlMSTRnVMkS84ktEf4trIwAe6WYjBytkujhxq3m8
	 wNbFz6PDJ7ewtpcTYDAdy/Fta2tAO8LjQ/a+ObhW2/uTa7sl+ZYZlJPjVSnftmyX2XwnC
	 X6ElzLXHhVj6ho2D/hWsZ5s1HbpIaEJnRuXc0XD9D77eJyuNDcIa15XDHHFONDIk3qpVN
	 jdJ2kL3ASGYeqmwIQhhEXYCnhiqRMqwWapQYm7JG4PYuetHk0aqQr30keSelixmQh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T0eombE+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8fEdjXY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDB9606A32C
	for <patches@lists.linux.dev>; Wed,  2 Dec 2026 19:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDB9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T0eombE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8fEdjXY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu80C1910293
	for <patches@lists.linux.dev>; Wed, 2 Dec 2026 19:41:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=; b=T0eombE+LdgBWIEM
	JjjEA1vN1QMdDjk5A4yuk4WbTTFVPbowdQCirRhVIH5Rd1P7IwNvd0OS5lwXj93J
	+hTl6TTFnfhoKBedaRu3lNcSXd737suVOqsP6MZIE6Am0tq8JfblkCt56GbzkkgL
	nMILnvuPVdCj2h8ezIG0q1jYjRi6Yv6t2SOnOrCmO1cZr/s4cvnBNRB/+w26adgz
	ZDSnyptIFjPdMnuSpCTyFWaABrnFEET3ZRdQQ8DGmY5xC4ASLntdOyUOFY7KoOG+
	wjPwYcR7RHUyMns4crEfW0XIWQBpRe5L3VCPyy7TVA/Ibu/f7419VJSHQvUVzDGR
	+5OVyg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4322nb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 02 Dec 2026 19:41:45 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso19821185eec.0
        for <patches@lists.linux.dev>; Wed, 02 Dec 2026 11:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240505; x=1796845305; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=c8fEdjXY0QEVs4OXXEYEXJ8ezqsPbt6e9kwicjRNcUaGRj4AsaVm+6wgssNn9KNUoD
         lylXqi4dnKpKKRfcmwhQJ5G/GFVW+QY1VAxaEpGCGSfQl4Rxafx9rJihkw1A3FPSJ8IY
         hS+f4hZYtRqzbUui4Ff6Dmh3iv/HmfZYgvGzf18HaLV8xM+5vJFGOgGVdr1emJgSHqM0
         RxxxpB4a+IHK1zM7jtWJAn118v8dS8jigYJd1eMX+vJo6dihWf0uB0512b0p1mxYgimY
         +fioahUE9Ccb8/gmf9pcB7N0MYZgcLRtQHWbFStFIMaQDIq17feTh6hxlfvjTIJImT2n
         3JDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240505; x=1796845305;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=XYuq05KDVwtwaw97VRhNvrP0gwSgZmDHTwoqU/yEAi2FJ0B66qj0n8JWQEfyIuCX26
         /uhFTYNfoDZTqH3GOa0g5j75l2/UK87GMceEwmRy3Pr+pGuyXaevbgv8VOo8robXmcoh
         kzsn1Fe8CEyou3xuG18nByi6XyIBR7uKAa0N47Yrh5fF8TJk1mJmnaUSlVY4jxZdEbV0
         avDZMS6kJ9kXYp8d1Uq1yH3EUYFrDov+sLekDmpoO1ym73OkLnLk9TvskygTUsNl0rDL
         68aIpkfKUo0yyCqKx47PXb9NgmL6Rb9fi0/ZyP98Wiv0gOEQSr4Neff3TWn/hac8rvDm
         rntg==
X-Forwarded-Encrypted: i=1; AL+hErHYHZhPZ1qde4ziitE+fpUqVWMcS+5GSCtjEVHgkjYXDiHGBCrkS/wp7UTHNmLA7OoNQir1Er7w@lists.linux.dev
X-Gm-Message-State: APuU4Z9S2LL0zvUeTGg3l1CDya1TDHvyuGJvP88q9OCHLLX6qRz/w2Ol
	pxSdbp6T3Za6ydyWNukQsDyMhQukU1/T3l2vjBarBY0t8DG0GXlfPYJPLCNo4hJh0qvahfatvVP
	0kZGywf3x9I/ms5pcj+Yl8I8CT9xMKJojsimjMjZxWVF/hdbkgviky8FVrgMY
X-Gm-Gg: AZFdTZe3C2hn8LmUaP5XtSMwzKzMAtQEFMTaw57GtSis8Ep6UwlF/BEegTqotUv7dA/
	xwBYys2k5us2Ac1e3B/N/7Oa4ony2XyoNvyAe4VcModW084mTj2K4uG6+8ku8ap5Hke3P7Nf6O+
	e0VdFm06Lmxear6O6MMcIUsCW2mvuNc87R9iEiXfxmNt+l+iJIP/8/ux5QuhWnDcBZY060aYWBZ
	SRIV3W/nffB+PoRZHI8OJmfCJ5v8q5BUXitvuaSSZvYut1cUWWjg8AfJJO/tEvx9JTx/WxYAQY+
	ycvLRmuCD7dEFDxQnHi0/TOsL9pNICNZn/q9VP4sZia2COTa0AFGqn6C2gWSBwm+ddBHf7Wlbrx
	YRFjHdSppRkq60kBar8/rPwTWp7NkDYQYJwHMS/TudBofzqMHincH5jq2qBE0KqHo9ea4frh/yi
	XC87bsIWDXkALLaCZ8oUtPDnsW+pc=
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761721eec.1.1796240504725;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761656eec.1.1796240504013;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm135235121eec.21.2026.12.02.11.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:41:43 -0800 (PST)
Date: Wed, 2 Dec 2026 11:41:38 -0800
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
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Message-ID: <20261202114138.000076af@oss.qualcomm.com>
In-Reply-To: <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX8Gfdgh1nrCPn
 uTE8bd05a7gGJd7un+CsR/u6z4CY0AVZDY7ePM/UYa7/dURqmjSfcxqlo04LfA0XI4CKZkk18hC
 LHb24xwnFemvDXbGyh9+tI+tb1u1DzqaHwCBO9AdRNI1S8A6jBX7l1sBohpmMDFrepMSgnG/ND9
 8Cn0Yy65v4Ux3tUEwPJLGjNVX1PjpZPkFUk2mRlFSqMq2VFydCNMpgtOD71LTrEGE1h9coyqgA2
 y491rQlFYjoXQCar7/o1P7s+ifVtsxpSNJrwgpjfJUz+e3pkzrHZTn3Msk6oFzitXOd4cGcO8fd
 DnXAwjqSzwohmV+PC/qqBlX1+V/ssg7ngSNK1Kzh2QVlnQkOdomIPuLd2mkDDwTvSIgIX+k9KIF
 vewNMzU1PXkszXtcDzaVxV5AsJRrf8yNNw+C5VSLSOyvoD7tOOu5d7R05/2JkWOHd0OszE8lVO/
 rX/Zte4WqTzTw1NVeTw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b107479 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=WqhlrvaR58K3jduf9mQA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX1t0BCvUeifdA
 akymJwCopVWrZEVAzJv7wKTmUE2mWlMS6U95unumHLe0mJ6o4OBEojGlgYjU7SOyaaOHcy42yNv
 pH7v1g21S89QTFTr9afhKqPVIhekLM0=
X-Proofpoint-GUID: IkweOWBXewWNVwe5ezzHV2AfX9lwp_nh
X-Proofpoint-ORIG-GUID: IkweOWBXewWNVwe5ezzHV2AfX9lwp_nh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020078

On Fri, 20 Nov 2026 13:51:55 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The only use for these values is to trigger a memory free if the boot is
> aborted by efi_pe_entry(), make it clear through the call chain.
> 
> This cleanly allows them to be used to describe something that is not the
> image in the next patch.
> 
> Reorganize efi_kaslr_relocate_kernel() with a efi_kaslr_copy_kernel()
> helper as clang isn't able to grok the original control flow once
> image_addr is only set by allocation.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

One small thing inline.  I think the code flow is a little missleading
with the update of *free_addr and *free_size inside a function that
wasn't responsible for the allocation.

With that changed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



> diff --git a/drivers/firmware/efi/libstub/kaslr.c b/drivers/firmware/efi/libstub/kaslr.c
> index 7cf68a6123946a..2f1f3e19583def 100644
> --- a/drivers/firmware/efi/libstub/kaslr.c
> +++ b/drivers/firmware/efi/libstub/kaslr.c
> @@ -80,10 +80,30 @@ static bool check_image_region(u64 base, u64 size)
>  	return false;
>  }
>  
> +static void efi_kaslr_copy_kernel(unsigned long image_addr,
> +				  unsigned long *free_addr,
> +				  unsigned long *free_size,
> +				  const struct efi_image_info **image_info)
> +{
> +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
> +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
> +
> +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
> +	*free_addr = image_addr;
> +	*free_size = kernel_memsize;

This feels like it's in slightly the wrong place.  The allocation
was what made these necessary to free not the copy.

Could we set those two just before calling this copy function?
Means duplicating these two lines which isn't ideal.

Or does that not avoid the llvm issue?

> +
> +	efi_icache_sync(image_addr, image_addr + kernel_codesize);
> +	efi_remap_image(image_addr, kernel_memsize, kernel_codesize);
> +
> +	*(unsigned long *)image_info += image_addr - kernel_base;
> +}
> +
>  /**
>   * efi_kaslr_relocate_kernel() - Relocate the kernel (random if KASLR enabled)
> - * @image_addr:		Pointer to variable carrying the image base address
> - * @alloc_size:		Pointer to variable carrying the allocated size
> + * @free_addr:		Pointer to variable carrying the address to free
> + * @free_size:		Pointer to variable carrying the size to free
>   * @image_info:		Pointer to struct efi_image_info pointer
>   * @phys_seed:		Random seed used for the relocation
>   *
> @@ -93,16 +113,15 @@ static bool check_image_region(u64 base, u64 size)
>   *
>   * Return:	status code, EFI_SUCCESS if relocation is successful
>   */
> -efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
> -				       unsigned long *alloc_size,
> +efi_status_t efi_kaslr_relocate_kernel(unsigned long *free_addr,
> +				       unsigned long *free_size,
>  				       const struct efi_image_info **image_info,
>  				       u32 phys_seed)
>  {
>  	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> -	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> -	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
>  	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
>  	u64 min_kimg_align		= efi_get_kimg_min_align();
> +	unsigned long image_addr;
>  	efi_status_t status;
>  
>  	if (IS_ENABLED(CONFIG_RANDOMIZE_BASE) && phys_seed != 0) {
> @@ -111,43 +130,36 @@ efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
>  		 * locate the kernel at a randomized offset in physical memory.
>  		 */
>  		status = efi_random_alloc(kernel_memsize, min_kimg_align,
> -					  image_addr, phys_seed,
> +					  &image_addr, phys_seed,
>  					  EFI_LOADER_CODE, 0, EFI_ALLOC_LIMIT);
> -		if (status != EFI_SUCCESS)
> -			efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
> -	} else {
> -		status = EFI_OUT_OF_RESOURCES;
> -	}
> -
> -	if (status != EFI_SUCCESS) {
> -		if (!check_image_region(kernel_base, kernel_memsize)) {
> -			efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> -		} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> -			   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> -			/*
> -			 * Just execute from wherever we were loaded by the
> -			 * UEFI PE/COFF loader if the placement is suitable.
> -			 */
> +		if (status == EFI_SUCCESS) {
That means setting free_addr and free_size here...
> +			efi_kaslr_copy_kernel(image_addr, free_addr, free_size,
> +					      image_info);
>  			return EFI_SUCCESS;
>  		}
> -
> -		status = efi_allocate_pages_aligned(kernel_memsize, image_addr,
> -						    ULONG_MAX, min_kimg_align,
> -						    EFI_LOADER_CODE);
> -
> -		if (status != EFI_SUCCESS) {
> -			efi_err("Failed to relocate kernel\n");
> -			return status;
> -		}
> +		efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
>  	}
>  
> -	memcpy((void *)*image_addr, (void *)kernel_base, kernel_size);
> -	*alloc_size = kernel_memsize;
> +	/* Try to use the image in place */
> +	if (!check_image_region(kernel_base, kernel_memsize)) {
> +		efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> +	} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> +		   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> +		/*
> +		 * Just execute from wherever we were loaded by the UEFI PE/COFF
> +		 * loader if the placement is suitable.
> +		 */
> +		return EFI_SUCCESS;
> +	}
>  
> -	efi_icache_sync(*image_addr, *image_addr + kernel_codesize);
> -	efi_remap_image(*image_addr, kernel_memsize, kernel_codesize);
> +	status = efi_allocate_pages_aligned(kernel_memsize, &image_addr,
> +					    ULONG_MAX, min_kimg_align,
> +					    EFI_LOADER_CODE);
> +	if (status != EFI_SUCCESS) {
> +		efi_err("Failed to relocate kernel\n");
> +		return status;
> +	}
>  
> -	*(unsigned long *)image_info += *image_addr - kernel_base;
> -
> -	return status;
and here...
> +	efi_kaslr_copy_kernel(image_addr, free_addr, free_size, image_info);
> +	return EFI_SUCCESS;
>  }

