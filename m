Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961120;
	b=f8gBcs038ng+T/kgFiXrX4pf7cEmHjn9zjndmJahbOt+YlrDrlqQQYxzvd234rXuGLtt
	 4PYW2CgWht6P2YuYOUXgW03sFRZRdINHo0pHrhW6xPZy0DX7Xsclc8LT8F1M3SgygpuGR
	 tzFh1B3DbkjH6HbRRQuGyDBJAlgpVyilV/LicXUxWqpl5YRHUO9nhi+0fo3YPPG8yGj5D
	 sHZOjax1Nk1sM2KikBhoWasNkYSVK50DXArjc5x2Neh6i7aC3OtAan87eMAeRgd1VfWJp
	 43HZJmuZY0romITF+qjuMdIlXe5FQd5Lz8rtBz/N7A7wMDHYyHgzOW1pdfQGC4sz0Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961120;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RPZ/xlibXij/XiRnFkXm5+z17w4AJFAJcd3QAEiFNXA=;
	b=EvolDfrIrCSk1qvdElmugX8QFh4AzsPH5hhBnYOMuDIWLaQWKOw0bxKDU8hMrEyZwEaL
	 8VdFE0ceK5yQqRnaBMW/NPw6ANVys7b+9LXirm0rAz4Zy0rXf8grkrlABZMrNkgVi0TLW
	 RWrEk3gPXriZqXh/jdxw9areZN/9oNnSG8QYS9f6g3q4oF50eT6e739BtU0kYZ93OFSpK
	 vqEl6gLKq4EERUSq2ChQ1JEMTUXqzzSTmr96PuawFNtQYCgS2jYpcg1vtAVCh2lMsfOxx
	 96uIaQHHvRYd48SsEaR9TKV4oHKv2z3n5r5Amt0OnZ6Y3YCr3ltXeQ8L1Y1vNIOlqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGWOpRg8;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A730606A32F;
	Fri, 11 Dec 2026 03:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A730606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGWOpRg8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=RPZ/xlibXij/XiRnFkXm5+z17w4AJFAJcd3QAEiFNXA=; b=BGWOpRg8705lBpf4a/UZMIwQIF
	iwvPrYjv497WzQyz0m3DIyHA4RkycJ4/2BrlXKOnxj/hYY/q19U3t5u3IkFD6rwx/jr2S+BqqFQhO
	QyIr+E4Qz3Wvh8Mtdp6PSh6COWiQbHgjJWog2QmCIVVqPYQr3p9Xff6I9ohC/Oea80DZBUAEqQTcG
	8rLnCihVF9ryb5ekAmLaP3Hg+W+rUpGIjkqqgyAetM5MejQ+d5IorC9q6d/FEi1vpexJvtbHyzhFw
	bgrReSTNNfBbq+apdKTceW8nQNcRtM+c0bymo7AXf/CFatOVOreYRfVcPO08JA8I7ZMrkNNfhnOwp
	6ss6bSGQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrfl-0000000HDWS-0SRq;
	Fri, 11 Dec 2026 03:51:53 +0000
Message-ID: <99fa8698-dd8a-4f3d-818d-829f54936aa6@infradead.org>
Date: Thu, 10 Dec 2026 19:51:51 -0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: patches@lists.linux.dev, Anshuman Gupta <anshuman.gupta@intel.com>,
 Badal Nilawar <badal.nilawar@intel.com>, Uma Shankar
 <uma.shankar@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org
References: <20261204200709.1834690-1-rdunlap@infradead.org>
 <axtuYoGfWc8pETr_@intel.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <axtuYoGfWc8pETr_@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/10/26 7:30 PM, Rodrigo Vivi wrote:
> On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
>> Make a proper list of the alert reasons so that they are presented
>> correctly instead of being merged into one line (for "Firmware
>> Download" thru the end of the list).
>>
>> Fixes: a7203f33910e ("drm/xe/i2c: Expose AMC alert reason through sysfs")
>> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261203160326.de2YUA8C-lkp@intel.com/

Yeah, that report came after I found the warning on my own.
Anyway.

> and pushed to drm-xe-next.
> 
> Thank you
> 
>> ---
>> Cc: Anshuman Gupta <anshuman.gupta@intel.com>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Badal Nilawar <badal.nilawar@intel.com>
>> Cc: Uma Shankar <uma.shankar@intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: intel-gfx@lists.freedesktop.org
>> Cc: intel-xe@lists.freedesktop.org
>> Cc: Jonathan Corbet <corbet@lwn.net>
>> Cc: Shuah Khan <skhan@linuxfoundation.org>
>> Cc: linux-doc@vger.kernel.org
>>
>>  Documentation/ABI/testing/sysfs-driver-intel-xe-amc |   14 +++++-----
>>  1 file changed, 7 insertions(+), 7 deletions(-)
>>
>> --- linux-next-20261204.orig/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
>> +++ linux-next-20261204/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
>> @@ -13,12 +13,12 @@ Description:
>>  		Read returns a single line containing one of the following
>>  		alert reasons:
>>  
>> -			"none"
>> +			- "none"
>>  				No AMC alert has been received
>> -			"unknown"
>> +			- "unknown"
>>  				AMC alert received but with unknown reason
>> -			"Firmware Download"
>> -			"Thermal Trip"
>> -			"OOB Request"
>> -			"OOB Reset"
>> -			"Catastrophic"
>> +			- "Firmware Download"
>> +			- "Thermal Trip"
>> +			- "OOB Request"
>> +			- "OOB Reset"
>> +			- "Catastrophic"
> 

-- 
~Randy

