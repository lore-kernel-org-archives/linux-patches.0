Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961960;
	b=G2/SvSNAiq+sPWzwEty3KDYAqIskPQC+kYlGaM4CDTDlMYsQcYc7aXfV6/hwxsZmxBMw
	 cJh2UOI6p0JOaHNYJ5JmqjlrNlhScx53FicoOqRsg4VF/heYHFsL1lcwZ35GRZCZGZf4Q
	 Iz0J7zT5MNEEjoiyLGWZM1CvXgx7xN3ZaNmIoaPfo2L/tFR4PxEWtC3PZkAJykiKGxWIl
	 54Z3bExk32J+w9gpExQ7kJ+VviwizvtIZND2C3dxvr3vBddO/JRJY24qe0SAVlk+QCgIP
	 6QXO8KWJFhZ5L+SJ0+W7A4Bsyk2v6kTnpwKPcDFEqTJbUouz4j9JkgpTauJW8ei7dSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961960;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EdqFzGfezsAl+EKDCOgoxl3BDBQMeJcwq4XK54UqVgY=;
	b=iuFSqJutNsW+hjkmzSOs8mP8sNepoZH+5irGGkwqzYuU/4Cztt0CTzEeFAUEjYg2TMCa
	 JyPNHN784f1p4qquZawxmbAP5tYJNmfcthGcMOIKAgeOy0OjoizE2YCKWm1zqUpzhuB4F
	 EixoU/DNXthWxLWiU+iie1YffwjlSQcpnYm+Ce/F0dRF+oFv68GE/S76dv1c9IZR0LRPQ
	 yfpnY3EYq6qKK2zRLAtM+b3g8RGryrMh1k47EOi1gB3J3U2a3gwLJ1ogS0G0tEKktD0yv
	 jXRnW67h7D6b1MxLgMM4G/0hjmVs8agieDCALozBkNRtuzdJIe8eFld5MCnhBhscGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxtx.org;
	spf=pass smtp.mailfrom=linuxtx.org;
	dkim=pass header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=JB4RQ4Ay;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C907606A333
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 17:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C907606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=JB4RQ4Ay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxtx.org;
	s=protonmail; t=1797961954; x=1798221154;
	bh=EdqFzGfezsAl+EKDCOgoxl3BDBQMeJcwq4XK54UqVgY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JB4RQ4AymULxKuh3vw5v4zbGCa4lOTz076rc/DIKPJ3MQ8sdvbVfGeJeTDSg7yeAP
	 3Kyx8pIOClz6jJB4xTC7YjvBodVKox4Uk+Dk1mOSgP7WDHGX9kHGhpc6QQ2EYgDHQO
	 DUsdrVyJN5kbpKee7cBtb/d8qyGFbLeeA54jGalkHkU6QR90WVDy7VnM4lmrFrnXcw
	 L4ITUbamww0fiKRBFkoUoFfuWYCD6HEzmmgwedFQ7bnacvcUNLlkRqgWtElUMIzQ5t
	 OWG+kb93t9GjI1tSJU/JkQtvI3+BhkAcDJ2SseydeGlxUCqOIE508ee3JhTlaesatm
	 c2JKsuKJcQTsA==
Date: Tue, 22 Dec 2026 17:52:27 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Justin Forbes <jmforbes@linuxtx.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <ayq40LO-HsQmePFL@fedora64.linuxtx.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
Feedback-ID: 225434474:user:proton
X-Pm-Message-ID: d0fbe19c34d00bad88a903e8c0d60dac67bd7d58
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
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 04:48:20PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>=20
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>=20
> The whole patch series can be found in one patch at:
> =09https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.1=
1-rc1.gz
> or in the git tree and branch at:
> =09git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.g=
it linux-7.3.y
> and the diffstat can be found below.
>=20
> thanks,
>=20
> greg k-h

Tested rc1 against the Fedora build system (aarch64, ppc64le, s390x,
x86_64), and boot tested x86_64. No regressions noted.

Tested-by: Justin M. Forbes <jforbes@fedoraproject.org>

