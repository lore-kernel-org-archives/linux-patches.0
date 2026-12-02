Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241284;
	b=zLQzFqF2h6ilr9HoQ1wUGJAg3k4XBR8SeY+BShQe5xKAQHcDLpwGVLAR/IS9mGnJd3oU
	 PDpO4OMbf9Z9iUlW3Lv5plgAhTUXFfWkXgzQxTdN3suYmsAqrZnmaJLFqt91exYof8g2f
	 pDMDQSpfmgxYY41cqwGI0Wbu2t9yT2aYUmLeptGbDGPSw2MfFIqLik5fn3crGegFt/m70
	 xvRetjrKapro5Mt4j6Frtr2xn0w+UWgWUr9Zcc8aW9oJ+Xc1L21Vi/c0H/Wi9RrrNnddy
	 MwEh/nQRUAU63Ka3eVd7ztXex5+3aDlaOyX84c1y3eh2PbPA/QKGn8pnIEg6hQRPxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
	b=A4XfQI1IUtK0y6h/cxaWe0ginajsITB8DJ7QJVvgr9+0i7WppJWudWQPSopF2S1Ciwe5
	 w+oKJLwiWQ6DuN2TO+xnEkvPtLBwQXTkabEEOyOwjE0yjbXdDhkBLU5ksbKEZGYJhe3J9
	 4UnMKtrF2dcgHFY/xiRRhsAm61XY3IhjC+Y7TkDuqJsiZhBZWbAoGHN2oU33KuRRfa+fY
	 TngpjZLx2gCqVWYtD/k8mLVncNsdAIy2+PgONDx6ukd1oDFLZoiAUA5yuTcWSVrhb8Cs9
	 rFDNgzJnBddJeHpZXIA4RBsAsMLBzTnPWR8O3IjPjykUs7uYR3IXQzSlprfXXekpUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMxAdxJm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8536D606A32D
	for <patches@lists.linux.dev>; Wed,  2 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8536D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMxAdxJm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Itwgj1273205
	for <patches@lists.linux.dev>; Wed, 2 Dec 2026 19:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=; b=KgTLQcBU1MojGgQL
	Hc1BZjV4Y7AqskLbcSDsV8NW+UtN1HxSp2rvMaGIgvavK1FRUjI8FDiw5+mP/oNI
	kIKZYhUAavd0rwWrfOusSbg9vEV6YawUF5GtTaGj8d5MuMUd5Wq/f1XGTLWvjmwa
	VoqupZoOzXMMlK8oIOdOlQ49uDJAh1XII055A3eaRwjmDGO5S8n1tXVV5eXGUzJj
	Z5XJNB9mTdqAXvn/smJWRas/kGvq9iaoukf8MkUOGJqyxQXqJqDfVeaHAGQLGlV4
	MBqdXrDcJi/W7Kk2Qjm3UJ0PbP+koJ2/+MAyvKX7LuXgC+GfuS0dqwwdLEL9NYOv
	E/JAsg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y1vm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 02 Dec 2026 19:54:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so20825805c88.0
        for <patches@lists.linux.dev>; Wed, 02 Dec 2026 11:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796241281; x=1796846081; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=WMxAdxJmj+oeGh3HrO8+om4+TjDtHreZPqvJd2DuiQpPjaNTqm+eKuIS80ozliJbcg
         OvWYEgMqFltw7/xHbzEfFA/aT+16ocDZvnFoCF0DDFfaGGbXIX5/1T7+X0UdUe7s4So0
         /FF9ThRFjNG9DAR8sSNlrzQYcFXLmijGtBunXS2pNgkBuOFd8uz99pt209t+QlOxN7RB
         nj1Ww3iQirUevVfXcO/tQmTq1RFxKGr18qz0jU6AgJo3Vu2k6y9/Uzb4QTmDxqYN/3Fx
         kxJaSmdBccbc7bMzc0r67Q7on7XrwBGIX6J+WgBZKidS+dP6Tn7vqPPjI4e5quioCd1g
         K/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241281; x=1796846081;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=gyOZ6o6JrCMyn2Oy7EYAJESPKMqn6tpibqeuvTditSv8FCmPej8bQhL8eAY1LsMiRq
         RnJ7jrEImGC7RdJePGihQDN8lQIq0C66osLu61OYtnETYu//wug5jYoCx4i4EvAammua
         lRdLYu/JtT7eLVs0Ww3CYmw11V19K+1t6V6+nOQqncz70XKNt73ZZuV2Kxp+/HqwPCG9
         i23V5RPyhS0ul1DI2GHokkQit39ttuxacHEljeUX2ELv3fBA6NZrSoXZTWNr7rQW0/O5
         rry7aSvi46ZBpcbcM7Ht8Y96npw3ik1mzo7ASsFBkJMeP3bj/wcg4IAg/fIbkZVV0l5I
         vrhQ==
X-Forwarded-Encrypted: i=1; AL+hErFigN6m987dFHFi/8eX67CM24lExZVP5aN1vc+pg5kZX2a0xxK/KWQYTMH2YECldG8Gec2RmCcg@lists.linux.dev
X-Gm-Message-State: APuU4Z8eWLOkcq0EWZWHr3gqPUVL2qwVCxSFoQ2P1JwVhEIppuvN9J3y
	yoa7DMJYgX6/SGl/HRWJMFFx0L6YZFdGDwaD1gKWztYXd4p+2RuHFfDm3+wsaPzJal8BJ0TtfPO
	EoCWuBexbB7YWeoSNyNplOc98NETO0e6p3eD3ppZWX15P0FO+VtEeVXpHWs5B
X-Gm-Gg: AZFdTZeiVZiKG2j+r8UF9eQmIpOEBdtGTocQ4Fvdwzd3ImGj59ORDA4a3g2bFEr9prG
	TaIkI1C/5XDcGYebP1diIiA1H8TzbDKwQanQkbymm8Untn5SjbFckjnAVoSz2DPQFMVJW0PjedW
	FfT5XLZFP9cgiphOqmk/vohxfWB7mS7gpue9i3CDBmvsZYU8hZCjQsCjT/sQ6fwj5lZAWt+bBQ7
	7/m1xCMCIJderg3O+sKAiqIDe+PEDbAhv8E79cFGLDQ03syqt02XtQeFoscLf+H1h98gj5DXcI7
	cNbuLYpyo/27lPryZk1oYhv/2yUZPD83rEW30KbD7M5gcLqwxbUxN9NoH5OfjRXgCHvjLPpRaQW
	02xEzBUD2NJrEO4H/OpwnMNLpeBt+3Abjb/8RXY07eVZE4immds2osrYFqp3pq9b/oXINPm+EYW
	eeYaLtnDoXEQCf1fdEzIIR1kUdjxw=
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046116c88.21.1796241280953;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046067c88.21.1796241280113;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm150370677c88.14.2026.12.02.11.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:54:39 -0800 (PST)
Date: Wed, 2 Dec 2026 11:54:35 -0800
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
Subject: Re: [PATCH v3 09/11] arm64: drtm: Call UNPROTECT_MEMORY
Message-ID: <20261202115435.0000430c@oss.qualcomm.com>
In-Reply-To: <9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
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
X-Proofpoint-ORIG-GUID: cbwYa0UFUf6N-uvJmz8sW3Ve0bBJUdS4
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b107782 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=mMb7A8rjthaqvPkL_QoA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX8ug8S83nA5Sn
 2Zum0pY1ZU1VKlPiMDb4jxn6XPLdVvOiW1VhpAu8GP8fIhR+l45PdvLsoVGqC+QbPFYhqINL+s8
 tD4AqSkTr4LEMlqH0E5r4slxjAeJCesKdhJPCQfvwNMexMy6tp8KLcjCut2ZXk29hhX8SUHp7ul
 73b8WWZRyBiRL3Pd0JozmWePTJl6OThHNkMCtFTUns8jZjFT2kkW0G8VVN7sCiiKP3VP7GPiq3Y
 BdJ7L/bPs3EAU+Yt0jsVhXDOjkp9O2mDVA5j2wvSBhbH9bDjurrdYLAQsb2cZvbz2r8UPsWpnWt
 ijvmoEmQCP5ltFCDqAX8GKvrfc7BVSrjFP9v9dl57T13JkCX7TFCES30iFEVORU8IFnu3172iBj
 lwOKU6SiqOQK20N17O8ENcf/Vr5h9/SRulvvXjJJRnypspAsUdIjJvAslFUou/NU9OSqVlDfQLc
 ySguoeGA+GO2W2tnk2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX4K6m50TFlAUx
 IjnUCWYerUdbwmPIR4r7fVp5oBYp/HSsytl51HnwQOBahstNqeZQtvL7pItS9E6lU5qU4QB3ZAN
 pRxsTHWLHScsLKqhha1lz78239hV7lM=
X-Proofpoint-GUID: cbwYa0UFUf6N-uvJmz8sW3Ve0bBJUdS4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020079

On Fri, 20 Nov 2026 13:52:02 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The stub always requests ARM_DRTM_LAUNCH_DMA_COMPLETE. On a system
> with an SMMU the COMPLETE option is sanely implemented using the SMMU
> global abort register. DMA_COMPLETE should be mostly a no-op. It
> seems to be designed for the region protection mode that Linux does
> not use.
> 
> However, the FW can still do something interesting under it and we
> should call it. Choose late_initcall as we know the SMMU drivers are
> loaded by then. If some platform does actually block DMA beyond the
> SMMU, then this would result in a noisy failure of built-in driver
> DMA, not a silent security gap.
> 
> The platforms I'm aware of are OK with this placement, and it is a
> reasonable place to start.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

I didn't comment on 4-8. Whilst they look fine to me, they sit out of
my normal playground so I don't feel tagging would be appropriate.

Given the essay below on when this works and when it doesn't this seems
as good as it can be for now.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/firmware/drtm/arm64.c | 39 +++++++++++++++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/drivers/firmware/drtm/arm64.c b/drivers/firmware/drtm/arm64.c
> index bf736ceb7f0368..07783d55275fd0 100644
> --- a/drivers/firmware/drtm/arm64.c
> +++ b/drivers/firmware/drtm/arm64.c
> @@ -3,8 +3,47 @@
>   *
>   * Support functions for ARM DEN 0113 "DRTM Architecture for Arm"
>   */
> +#include <linux/bug.h>
>  #include <linux/efi.h>
> +#include <linux/init.h>
> +#include <linux/printk.h>
>  
>  #include <asm/drtm.h>
>  
>  struct arm64_drtm_handoff drtm_handoff __efi_data_handoff;
> +
> +static int __init arm64_drtm_unprotect_memory(void)
> +{
> +	s64 status;
> +
> +	if (!drtm_handoff.drtm_enabled)
> +		return 0;
> +
> +	/*
> +	 * Currently Linux can only fully support a DRTM implementation that
> +	 * relies only on the SMMU. This should be called directly after
> +	 * attaching a driver to every SMMU but before binding any drivers that
> +	 * want to use devices attached to the SMMU. Our boot flow does not have
> +	 * a way to do that, so for now call it here.
> +	 *
> +	 * For SMMU based implementations their UNPROTECT_MEMORY is probably a
> +	 * NOP since touching the SMMU here is forbidden by spec, but they may
> +	 * still do something interesting so be sure to still call it.
> +	 *
> +	 * The stub excludes the most likely case of non-SMMU by only using
> +	 * ARM_DRTM_DMA_PROTECTION_COMPLETE, which is defined as:
> +	 *    Complete DMA protection is hardware-based enforcement at the SMMU
> +	 *    that blocks all DMA from Non- secure devices."
> +	 *
> +	 * For now if people have such systems they cannot include built-in
> +	 * drivers for any DMA devices, those have to be modules to be ordered
> +	 * after this.
> +	 */
> +	status = arm_drtm_unprotect_memory();
> +	WARN(status != ARM_DRTM_SUCCESS,
> +	     "DRTM: failed to unprotect memory (x0=%lld)", status);
> +	if (status == ARM_DRTM_SUCCESS)
> +		pr_info("DRTM: launch completed\n");
> +	return 0;
> +}
> +late_initcall_sync(arm64_drtm_unprotect_memory);

