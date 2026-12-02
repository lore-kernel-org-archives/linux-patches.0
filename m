Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246495;
	b=KZ4pE5crYj1vm4xmyLxFoj/nqFsFpdMm3O6N3luUlnjVaHBiiMI531EjFeAA9Sawnhx0
	 I9pSKROSAUH2dxapDKZm9Iuc3ZollmMuXoRg2Wnn1PWyU3uW+LxSfsAejM6iDZtdlF2Jq
	 jipgyhAMLz/wlQatyQLw1Zt4r8XsVFU5sptMLesUjXwbRG+uXURgCjxUGTVOZdoY1f1X0
	 wxlMR3wSvpqN1YHQ15TGdgzYmNZysc3IrfatSOl4L7pt6gCMYJyZlpLZPVjyY6+ob8Fyk
	 ErFSddQv2dQXlOB1r48lWNbR0oE0mjhQHdbyzhAgGa2KNHV0i2OV5OQ7DNYBuGX4sJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=;
	b=bcmvMV0u7SGafP25vGAn3FDamUHGHFSnW/biWSLPYE7vxaY/zvSDorqj/OR3ziasl3cJ
	 M1ijeD4HFEABtjCyNnlFrZ0GdjxYgi+2UgYIyQ/clwHGPT6idW4fPAt8fMSt7ifx3984W
	 n6xYwaxtDs1tKYt+Rk2GvtHLtZZbATlmhXUCWMr73y8EiIvA+kodxVMTadQdydEUuMrI7
	 77vxF2jYO4ImNeakywd57NOy46SKwOM2U3qDqfzzqDJEG+OCTyW8PBapKC0VgWi95ZlLF
	 FxI+qwhE1WYhDHidmlZ6U+rrEabllyMRh40/bjVZCXaH7TQWYmAFaydIgPcR4ozdEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNUz+3CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITfo+keX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B8E606A32D
	for <patches@lists.linux.dev>; Wed,  2 Dec 2026 21:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNUz+3CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITfo+keX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGbA5944251
	for <patches@lists.linux.dev>; Wed, 2 Dec 2026 21:21:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=; b=hNUz+3CTbty6RBAx
	mtLAdKwLolDLgY/pILH5ydEhD85TSUBgDrnyEpW9WwwjH10XnDgXYQbbsT9udxfy
	RkiGe1mjkr6G3xfAUQ5KGZlh5lYpfQF01hF5DsQHA3a5yiiTWCK+t1JP3Gt9ncxT
	Cy9bvcCr+ukE85R8x4ldKF6hk++jbs7f2uRK2+m+uKTpqGEEMt9ZXIYVOtb4CmME
	HVEB+vshyxQQgugujQRfYHoShrDaQKXujXYul799cRixzv6HBnJAUAhUce5qyLI3
	DNjikTtxbA8gTOWVLg5wygA2L8JlFPXOAirGNhEaH13dvx3MSykTpBK6/7TpJmfH
	GnstBQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx2mu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 02 Dec 2026 21:21:34 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b592e9841bso14803279c88.1
        for <patches@lists.linux.dev>; Wed, 02 Dec 2026 13:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796246494; x=1796851294; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=;
        b=ITfo+keXLBf0U7klV44Mca+V3D5A7KGlabFM3orF0yYmhnQ8HloPYN1/C+TX2N0tPn
         gtxVbSq3PeI8a39dAYrVONBd+BKoNBnjvkgXsUeO1hjaCmKTr/N20cPquYzutR4Byr+G
         youGsqv2F7nLJqaZLbpRYLrKdK+bZ9yWWkfIB8iATaDNFwHQcfdj0Oy5EM762mzfbE0z
         giUjI+kSY/HIE/6UBlBJvVy5XW+/CpZPflF6ZayT3AGZuzon+XKAbIDCQwrUiMe7NbiF
         CF710WkxC8ealQMoU4kca/Znq+S4ex6xsTcVkwe5MnhU5IBnVUYDtEiIfmfoX0e3UhaT
         us2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246494; x=1796851294;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=;
        b=uL+LK3jBYE4RpxLbwcIHYcQqpsNYqVzmvNinBKDNtfmckD1wtPDL3yOTtFLNDevHMr
         A6FhgEJRf3NNTxdv9wxMtGrPdPLrH3QdLaxlOn/0X7Q0Jf+bXBeA6ztWTaGA37+lrnL9
         z/IjPZ/Q17YvApfVX115oMpSdpo5ZmauiFADhoWsr0zCL+kJnVMbS/VLXW3NKM7xqBgs
         kfoYE7aMX15VgxHFW9BQvL77FBwu3Hn6sYZvb7SqPvSqELIaP+VpZwYW7Ab/rkeMGubH
         fHylQ6+tskYvUsdnd2+tlu8fZKGpA305v4fXtHpqkQmUAz1Kdwd3zyw0SowmphO9Q6e/
         j0cQ==
X-Forwarded-Encrypted: i=1; AL+hErFXFTsVVKYBbARFmmJlca0TKCY4me+Zp7xRuJNuuikjxS0jBVlqaQ+FKdiF0bBZdOGD5/ty23D7@lists.linux.dev
X-Gm-Message-State: APuU4Z9a4PwWXzRMwVPEoJ5dwxNuBiP7AcCQG5LlaS2nC7w/ExNuvxAe
	KqBsEuF4HjsMqQ8PjADSBslwMPYP3Za/+inbuynZnANMQ7P7FsGgBe4KrQninamT5FmdB312WaG
	0U76aPoZfpy6suID2W0DHFRfYhkdO4sgqBqVKYTf81Lt7eP6acEXLJ1phHp3Y
X-Gm-Gg: AZFdTZciKEtvV8OJTfCFG6CeQtmQiQgXkoJmH5xXaAE1xsu8DAX/hWm6zPrjmBSYbgm
	ZkuLN+5rwrHpMwRbcz2iy3OeE/83lxxqI1Rqmd4DuigX0m4dK5659iUr1P96DnCfVf+jkfBGioL
	fg7X+dQp8Ml1mIkiL9zVayt1JmCcwApyqf0PI5oTXLXKEpixYJ+EK58ZrGpuZa0zP7lmrELol3S
	I6gjllrU3N2OK/6iTq7YN6EzXFj8XS73NOyNB5+a67TpLiPIwGIHPYd7kldPiAxAfrJ0TdRD7cO
	1aCqmxEdGLNIoYKzbzGmxNmZgIb0T+yFnrrYS2PAocatUvZpnfhyK+vCUrBX+iNtqa8OKmBsuhV
	aHN/6ZRSc07cAfC4bP8kKk7o7fRrzO7Jxq3WsM1QSiayhGiijOxrcw4I8Rv4I7dPcepSHmFSKi9
	GMzHQZoIi5I2JFlnx9FFkpDyzkekk=
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr11176250c88.15.1796246493602;
        Wed, 02 Dec 2026 13:21:33 -0800 (PST)
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr11176224c88.15.1796246492911;
        Wed, 02 Dec 2026 13:21:32 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm156833809c88.9.2026.12.02.13.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:21:32 -0800 (PST)
Date: Wed, 2 Dec 2026 13:21:26 -0800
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
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can
 be used
Message-ID: <20261202132126.00003151@oss.qualcomm.com>
In-Reply-To: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b108bde cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=WZJADADnZ8VQ7vuQ:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=hxPuknAiZnPdgHUYtZ8A:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: xfzRUYDy8jyxa9JKsWSYmZbzY1D7BV7a
X-Proofpoint-ORIG-GUID: xfzRUYDy8jyxa9JKsWSYmZbzY1D7BV7a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXxkXBiWecH3GN
 HDPvVRsQ9+RIylHOACszirP7dezPNy23zPbiEEsJhyOfHdcE8XYZN/i9Xr9XyF4TvMwDZxaKuwC
 VcF9lMjieM52/VgTKZmHw5BBtwjkObI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX9BpIoRfCeQHO
 DzDhZrb5hneApffArkiFiwPvd1ypFJf4jb2PLl8OKNbFAkUHa666MO9S3w1WY8vQdV9a0Odm5n4
 /vYf9i7F2zrfyTKUQQxqxuPTxBNBMRxRxwRICAjPQ0MWYscHHgahSLlFq6wdPFP3hO7hxhgKf0c
 0oz/mayn3S8hQzrbbQykAWKRpOZBGoQDcKwTDUk4RJCKiBi8g00TP6N/dN+4w0IglHl6kiKrswi
 T33soNhMmJrkCBBH3+m31Im0nFeSVVM97ujRPijSgrel61wxLZEkJsRSF7Wz9fQtPwGUYyQUnwV
 JkV48FyFnR5DKCAZsGvrUYxmr14sReJTIC5z8gKrt4HE6Zdemhm/CkfvrPJiKGUNLvf70Vegiy+
 Kbli5igSokzOaieHjJrdGCjCDcGvcAUZzGB5eXM9eKn30WvDcJRohjfi6cidtAk1DETuY1TUysk
 ZmshLfaz3YbWpXKt6Ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085

On Fri, 20 Nov 2026 13:52:03 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> DRTM is defined over SMCs, but if the stub blindly issues an SMC the
> machine might crash. To do this safely and automatically, the stub has to
> extract the ACPI_FADT_PSCI_COMPLIANT (without HVC) from the ACPI table,
> then check with PSCI if SMCC 1.1 is supported
> 
> Implement a really basic ACPI walk down to the FACP and pull it out.  Be
> strict about parsing the ACPI. Put it in the drtm file for now as it is
> the only expected user.
> 
> Follow the overall design in the kernel and finish up with trying to call
> ARM_SMCCC_VERSION_FUNC_ID like the kernel does.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
> ---
Few trivial things.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> diff --git a/drivers/firmware/efi/libstub/arm64-smcc.c b/drivers/firmware/efi/libstub/arm64-smcc.c
> new file mode 100644
> index 00000000000000..a722522e1af85e
> --- /dev/null
> +++ b/drivers/firmware/efi/libstub/arm64-smcc.c
> @@ -0,0 +1,212 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES
> + *
> + * Determine if ARM64 can use SMCC 1.1 calls.
> + */
> +#include <linux/acpi.h>
> +
> +#include <uapi/linux/psci.h>
> +
> +#include "efistub.h"
> +#include "arm64-stub.h"
> +
> +static bool efi_acpi_checksum_valid(const void *table, u32 length)
> +{
> +	const u8 *p = table;
> +	u8 checksum = 0;
> +
> +	/*
> +	 * Nothing this code walks is remotely close to this large.  The length
> +	 * fields are firmware supplied and are used to bound checksum loops, so
> +	 * cap them to avoid checksumming forever if one is corrupt.
> +	 */
> +	if (length > SZ_1M)
> +		return false;
> +
> +	while (length--)
> +		checksum += *p++;
> +
> +	return checksum == 0;
> +}
> +
> +static const struct acpi_table_fadt *
> +efi_acpi_find_fadt(const struct acpi_table_xsdt *xsdt)
> +{
> +	u32 nr_entries;
> +	u32 i;
> +
> +	nr_entries = (xsdt->header.length -
> +		      offsetof(struct acpi_table_xsdt, table_offset_entry)) /
> +		     sizeof(xsdt->table_offset_entry[0]);
> +	for (i = 0; i < nr_entries; i++) {

Might as well do

	for (u32 i = 0; 


> +		u64 address = xsdt->table_offset_entry[i];
> +		const struct acpi_table_header *table;
> +
> +		if (!address)
> +			continue;
> +
> +		table = (const void *)address;
> +		if (!memcmp(table->signature, ACPI_SIG_FADT,
> +			    sizeof(table->signature)))
> +			return (const void *)table;
> +	}
> +
> +	return NULL;
> +}

> +static bool efi_arm64_smc_conduit_available(void)
> +{
> +	const struct acpi_table_fadt *fadt;
> +	const struct acpi_table_xsdt *xsdt;
> +	const struct acpi_table_rsdp *rsdp;
> +	u32 length;
> +	u16 flags;
> +
> +	rsdp = get_efi_config_table(ACPI_20_TABLE_GUID);
> +	if (!rsdp) {
> +		efi_debug(
> +			"DRTM: ACPI 2.0 RSDP is unavailable; SMC conduit is unknown\n");

It is long anyway, so definitely go longer and avoid that ugliness!

> +		return false;
> +	}
> +
> +	if (memcmp(rsdp->signature, ACPI_SIG_RSDP, sizeof(rsdp->signature))) {
> +		efi_err("DRTM: ACPI RSDP signature is invalid\n");
> +		return false;
> +	}
> +
> +	if (rsdp->revision < 2) {
> +		efi_err("DRTM: ACPI RSDP revision does not provide an XSDT\n");
> +		return false;
> +	}
> +
> +	length = rsdp->length;
> +	if (length < sizeof(*rsdp)) {
> +		efi_err("DRTM: ACPI RSDP length is invalid\n");
> +		return false;
> +	}
> +	if (!efi_acpi_checksum_valid(rsdp, offsetof(struct acpi_table_rsdp,
> +						    length))) {

Could use acpi_rsdp_common instead of offset in the combined structure.
Not sure it is much clearer though.

> +		efi_err("DRTM: ACPI RSDP legacy checksum is invalid\n");
> +		return false;
> +	}



