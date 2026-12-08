Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752646;
	b=fxOMNXw0WKSsCZytuTeqCT7uz5vxw4Ikev1O4Vn6AtuNcWDRa3MGldjINRDWnwxqBMIn
	 7AOoZxDF8yJRblsKmbd/JdVTotjMOaaM3OvNiKVi3n0Ow2SNFb9QLwrhovCCqdiEMUfui
	 e//PyFp6XP7FO69dpDs0a7I9TRzhjb6SuVbCKJA2s8TEbeWtd90+JjO5iBXqHE6+tE/Vt
	 nIkX6XOoL3IT+OFl0QW5P8JaAh12e2zT2R9YxT13w9ml4KGlZRncP2Kj8wWwFV88gLdXG
	 2l7vytk6zS0+mnUK3rwhS2vO3HZ3Xd2O0Ih3TGAVQqolWgF1uJkUPZkyMwTPNWkRa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752646;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tgCrIBPTK0aUwLCkUoF++3KaPJFfZgb8idi64mzEcfc=;
	b=AZMC9EUXZaAzAqSMWdlGD9rhLPkvJbWjHmsPpF17DaZa2V2PD2QrI4vfk3gUaYYnUaCv
	 xXO/7zhyO/KvvXnOXVj8iRIi+gLxQVGPd4lML+lqilQyTw65nkg05IM0r+0jno0Q25cBB
	 HcXAD5paPMv6NADLkU8bEgL65TjwyXSE0QFttKphWZJgEWyocoKT3JDnpNmDQW2V1CEHV
	 yaOaNSsuOsOcfGiD0IxG/idQWDDoERfyt43hfIRfrDQNflbvp52B4GToOAljqaSTH7CyB
	 pVHZNpKbTVnmvsqDHBpgdKRX04UElZua5+pVHy0qKj/9ux9/G+rVVdFymg2yN4APVYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=cKAo3Kxp;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAEA606A31D;
	Tue,  8 Dec 2026 17:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=cKAo3Kxp
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id C2FD940E0277;
	Tue,  8 Dec 2026 17:57:23 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id adjAlCJ_7f5m; Tue,  8 Dec 2026 17:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796752640; bh=tgCrIBPTK0aUwLCkUoF++3KaPJFfZgb8idi64mzEcfc=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=cKAo3KxpaU/CkH66eEIwofcAwapJi2plsPJHPLn0tOibqDFYYSFogZrDeo9/vQbX4
	 4CsJN84qZwuSujgGxarEMBm4Gsaa2vfpoG8eJ2IevYm7QG9rEHwHLJkGnxJdl5tX9m
	 SQni57st36eOkh3dnkMsz90H2jipXq6JfgcXYTH4jo2o/FltFo21LomUOc5sSMWKSL
	 62NEr7dCs5OVv7P2D6kA+d36H+xWy3Fatrduin6T4exUOjfbQAGXJq9Fkrs7LBO0HE
	 Y5M1pKhJLFqFEmfqAclnDEflPrr3MXtv7RmTf0yVxGlv8WtpbBP2K/CUtJp99iXIO9
	 KzOeMXUCJfPiqv6uKFZR5w9P3uz4fDVfEr1Lxye/ncR4hdLOocU40inSFyYNJKK2Av
	 ulqry8BDQwKNHya1+v/GS+H/W7k/7zXjqaHR4OWI7/UpiaXtpyqJDHvNq0aTmTgNvG
	 a2RHtNPnEsBsZhkzEcym6PAhSu5n4kT0EOBx8tKMvY6Qn9Qw8CTXMdMSVf2h90gLFd
	 QMmnGPwc9rBMVYP/Ysi/b+EHByaRYXasemNL7wSdAOyRQlA9ybtDa4pBACXqbnK5V5
	 nWvp9h1T852fi2WkP7EIEmrip6ZqKWO2DvPqn2s3uCNuvYNzyujXgoIZgYxcm76IUn
	 7QNCpHfxdo4T/6URi82cvu5M=
Received: from ehlo.thunderbird.net (mobile-166-171-251-17.mycingular.net [166.171.251.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 110FA40E0244;
	Tue,  8 Dec 2026 17:56:54 +0000 (UTC)
Date: Tue, 08 Dec 2026 17:56:51 +0000
From: Borislav Petkov <bp@alien8.de>
To: Jason Gunthorpe <jgg@nvidia.com>, Tom Lendacky <thomas.lendacky@amd.com>
CC: Michael Roth <michael.roth@amd.com>, Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
User-Agent: Thunderbird for Android
In-Reply-To: <20261208173750.GE139675@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com> <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com> <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local> <20261201130704.GE114472@nvidia.com> <20261208155029.GA945960@nvidia.com> <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com> <20261208173750.GE139675@nvidia.com>
Message-ID: <9102896A-A288-484A-9246-9762526C01AD@alien8.de>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 8, 2026 5:37:50 PM UTC, Jason Gunthorpe <jgg@nvidia=2Ecom> wrot=
e:
>On Tue, Dec 08, 2026 at 11:33:16AM -0600, Tom Lendacky wrote:
>> On 12/8/26 09:50, Jason Gunthorpe wrote:
>> > On Tue, Dec 01, 2026 at 09:07:04AM -0400, Jason Gunthorpe wrote:
>> >> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
>> >>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
>> >>>> sev-guest=2Ec is the driver for the Root of Trust inside the PSP a=
ccessed
>> >>>> by confidential VMs=2E
>> >>>
>> >>> "The driver provides userspace interface to communicate with the PS=
P to
>> >>> request the attestation report and more=2E"
>> >>>
>> >>> So "and more" is no more?
>> >>
>> >> What do you mean? The weird misc device is still there, but other th=
an
>> >> the symmetric key derivation it is already all absorbed into
>> >> tsm_report and should be obsoleted=2E
>> >>
>> >> Is there some other "and more" I missed?
>> >=20
>> > Are we good on this now, I'd like to pick up this series=2E
>>=20
>> Sashiko has some good points [1]
>>=20
>> The Kconfig option name changes from CONFIG_SEV_GUEST to
>> CONFIG_ATTESTATION_AMD_SEV_GUEST (which is a pain for distros) as well =
as
>> the default for that option=2E
>
>kconfigs are not ABI we can change them=2E Distros will follow along=2E
>=20
>> And the module name changes from sev-guest to attestation_amd_sev_guest=
=2E
>
>module names get to be ABI if someone cares=2E
>
>AMD should have never created modules parameters for something dynamic
>like this for exactly this reason, BTW=2E

No, AMD should've used its crystal ball to figure out that Jason will want=
 to move that driver at some point and then code for the future=2E

Stop the bullsh*t!

--=20
Small device=2E Typos and formatting crap
