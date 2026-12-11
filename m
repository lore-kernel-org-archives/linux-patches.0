Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000797;
	b=z0q/nGO/OdpuqjrjGkNLPXzcCxV9YgdAIurxHprdTX+qnQ/9A9YUTLF2v0X6dkdOYVt2
	 opAaHXT4LYs+dbVRQD1pnzZVN66atHBGylAUG/UxEK0oMLaBceWoLXeI0gqUDEWvzgCSL
	 tKt8gS6qfpL3dfE7XbJRsydRMqQOmerxf9nGei3pRCyRlIY1tr9uPRza71jnmDd/S5DXX
	 TGJWJeOBfEf22L5QWqdnh8XrkynytoDXEftXMq0Q8NAiH79k2lY53uKr1cku6I0/bwh9c
	 XFtO9pDxR8WhQNAtRvZTwL0nT1UJQzf/Cfli7a2yEn2S9184iPnX4ryy4Oq0XB7VWmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000797;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=cEKcwePR2oSlmqF7+KPAgpDvHbofh9P+lKCja0kNVQ0=;
	b=ugaU0qKtZn4XH8lq3PynpcUDm+t9kXLHRYToXr6rtzuLzm1Zb/QydepMveMEb/2j77TW
	 jJVKixP1MkdkUF0HFTMAyOqvcjPXhams/qlNMo92rPFGtuK3cKWijAl53s9lDo4JAJNoQ
	 60wKX5dl7xEnHeprs3aGIkhYZsLZ6pB6NP4LOrhPhe/EW2QaXxu2FXhgx7zvVrSldvxEo
	 vsjQJUjWlyHat3akV3Wzdh7onuJlcm89H87PfN27HiCvWvqQnJ/QkkoK/QDQevtSllX1L
	 RLFbji6IboB0FC8eNluveFbvDWy66DtgBy2JoV6LiADAHqzjmXOp0BmuS8re64MqWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=eV+ZFaND;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C1F606A33F
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 14:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C1F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=eV+ZFaND
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797000753;
	bh=cEKcwePR2oSlmqF7+KPAgpDvHbofh9P+lKCja0kNVQ0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=eV+ZFaND8VvtTCbUYALatmN75IHyAB2zxUEJq7RSzslO8nocT/KGtr8j+vtyHAfoF
	 mNQ82xsQxWfHp7QFppFdVNfRPtw0oOj/h81dJr6Wfx1lVl1EIX44RotL+UU7i92w+q
	 cXqegSeCwYdzMcf01upEXz83idAbWbG05YJTrKDY=
X-QQ-mid: esmtpsz10t1797000747t4e36a635
X-QQ-Originating-IP: 5VxTkQDFq0Rrcf14LZozEAubgKLGorQD1M1A7Oo7+BE=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 22:52:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 12378751792528817737
EX-QQ-RecipientCnt: 21
From: Wentao Guan <guanwentao@uniontech.com>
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
	Wentao Guan <guanwentao@uniontech.com>
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Date: Fri, 11 Dec 2026 22:51:59 +0800
Message-ID: <EEC4787DD0E2C98C+20261211145200.4011384-1-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
References: <20261211105158.476393655@linuxfoundation.org>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NRN3UPsLzYKVMshG8Hay2blDdTsWTsC3olT4vnQFGGNzDdkkBc84HT4A
	gHM408Gl8SsA1W3KXqf2fOTWeMl6zTiF64q8X2BpE9+nZ83xUzbuhKpjneA9+GwZ0sBRKe4
	cvcTJ6q/1QOgIezW4CxfJlDe9nGUAbhNw9uOdPkG17LxZmE26ix9Qb2Fk5dshsAmDXs6h+Z
	GNoon/z7oC7Dw5VvzQoH07ClgfiyU9ty0Fxe+/J9I1rT/0bJiotXeB1+ZBRxERKw3NrYOlt
	aROR5VnBFZxO0G0T/roH5xkG5/KkvikXnLD4NB+ikjoUwU7/9WoPstKV1mPiufou4WeqU+1
	rkQRm6m0eBmn/+mgNgg4mBXwdJYegkbblxw/OvKdu+PYgtD/DvyZIb23taf1+nsJOVZx10h
	B8GKH7P2p3wfihzpbVRmm/zGh7w7LcTVEAuZ4cImjMHA4TWdKih0VxlwjCXHRo4eTbBAfQD
	MfodoW3fqe0wHWE3BFZbXS3k9F8wYhsNHD0bU82UKNwqF5xfb0BCWBJSLwPulJAM0P5SF6f
	m99o0gkDw5Vj69O6urQygz4pLPMj46WunyL2MOxsIsr4a8hplArjgVEXXnxBk8AM+iaoORn
	9hlLOkfA9vdDQWiSky3qIMbZPVN3NdDZI4nkKyu9J0KEz+RTXFkrwwGzQI4CnlhF6RhP0Ei
	SUz6JRO1SvVP7se1PE/79pbIOjyGxJr5Q4obfdP1t/Bx4mCc8K5qydKFGl140W7os1RzZuz
	42UzTH05srWJUpuiN0BDe/ubQKZnFR4GMQsR7p61DwGKYVPI5Jrk7xVQ03eJPJuOFPmNKHr
	8OnlYhZ5tyddWfOnY/GGglBBd/InQ/owUy9e4T1pbIsOhbO3V3CgSDaAp0qDHi3/9mtnzte
	s/BpELJFyZR/CNg1cuAyltDRxk65W736Eae+83sAGMgSkRbLMDEjYGe/GFhLfEaFeH877gO
	pLvLlEwk4GN3Htkm/+wUe46gPhzTafjuusVq4O6gYduZHYYOFqY3ifbwbiE31WD2SAksE1t
	b1LNTKZg5jTf5i96IiEnA5YUijSDrBGQ5cl992w+tQ2uCwOMaAJyXtDf3BhKyQVTvNMv5XK
	cSKOxiXt3z2
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

Hi,

Build tested in our x86,arm64,loongarch,riscv config successfully without error.

Tested-by: Wentao Guan <guanwentao@uniontech.com>

Best Regards
Wentao Guan

Log:
Linux version 6.6.165-rc2-arm64-desktop-hwe-g997361a7a698 (guanwentao@uos-PC) (aarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #2 SMP PREEMPT Fri Dec 11 20:38:11 CST 2026
Linux version 6.6.165-rc2-loong64-desktop-hwe-g997361a7a698 (guanwentao@uos-PC) (loongarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #3 SMP PREEMPT Fri Dec 11 20:54:50 CST 2026
Linux version 6.6.165-rc2-riscv64-desktop-hwe+ (guanwentao@uos-PC) (riscv64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #4 SMP Fri Dec 11 21:11:56 CST 2026
Linux version 6.6.165-rc2-amd64-desktop-hwe-g997361a7a698 (guanwentao@uos-PC) (gcc (Deepin 12.3.0-17deepin18) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 20:20:09 CST 2026

