Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974440;
	b=0L9wnnVQpp1ggByx7lGh+cDw2tEEy2uvQj9bgLjWpFV9JnfwW04TlBgGB0Urxepi/1sm
	 m9ahS1+ynbmgIyvjOA3/Gh1Yuw05793gNyKcReI38fN5Q+WyuwjqUzWEZ5xf9MaWTIRLI
	 gtgHUr/xicnJSuiXrKmlucsyLtX9jJNUyDl8HbVoHEgkVNf4OpNarFXnSXYcbTjqNoE4I
	 dCmZHV/lqjgpFxYujoq/VO0XyZtzTrzHr/jbrAJ388A0rzbMD4jfcXU946TLPtO+Xae3P
	 r2c0uP0RxjiCUIKdOG7X4D/cvPxFjzus9M1YB7TLL4+tCw3CZiz24zC046GfDcLrq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974440;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=c8+tDcx7JERFekQGMDZw7R6M41fpGYhLdDI/zOZOWkk=;
	b=ys5ZosmVLCgf3pTg+0xRAVY1Na89qI06K7JktIg0/Lo8OvjbeZ3cJVrjSrPEpRX3fm0r
	 Ol64lyHlpYxGrISpT7AnT39Ls9NGSQqyMoPqLBnmlSpQzPuwwIcY41hvKG03+uySCRpa3
	 bI24wHgt1BqVOWX31QB/gw4esZHHGUH+UD5lG7Rhu00XaPgeXoJT1zh6IGWSixsAv0mk1
	 5PvzquvzsTZhxPooPluY3zqYIBugYf5BD7jQRs2Q8aXspLhDD5bTdliJNkwZISY3WviO9
	 QmWn0gpbN+MTflP863oewGV99chdwaZ+fr1cMgmjBhuebOQd1FOyDTfUteQ2xC7BUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=0x1dhoCz;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCB5606A31A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 07:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=0x1dhoCz
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 431F51FD33;
	Fri, 11 Dec 2026 08:33:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796974436;
	bh=c8+tDcx7JERFekQGMDZw7R6M41fpGYhLdDI/zOZOWkk=; h=From:To:Subject;
	b=0x1dhoCzkvZdQrBEK8BiY04h7F/YT208dsl/Om5jAhw2W8j76vLcY331a/RefP/sN
	 myCAOucYIyTMKRMnhpJ3KDCERhizVNy6lznvU2cG4VVE4wj+jhKk/334E6gkm0rXJw
	 f1+joKLl7mWx0LNoF3j2hLsQ392LQTGpgCAwUIG73PWRSqnkLv1pQiCl8gWJZAGExz
	 aMUJWhjbGbfKl94CKoNWqGYGzFi2lI4EBmTV3ny02DShwr/MiL/DLpCRbppqZFPugN
	 +JxcOiXfa3rSThOlBzy5goJgrUKShD0gwt1wCicLRwdq0ETSx6YSH+XDI2pK4zRWDn
	 hevDakJMSq8eQ==
Date: Fri, 11 Dec 2026 08:33:51 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	sungbyeongchan <tjdqudcks0424@naver.com>,
	Matthieu Baerts <matttbe@kernel.org>
Subject: Re: [PATCH 6.18 336/588] virtio_ring: use shadow flags when
 detaching split descriptors
Message-ID: <20261211073351.GA13118@francesco-nb>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.633329701@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210134040.633329701@linuxfoundation.org>

Hello Greg, Sasha,

On Thu, Dec 10, 2026 at 02:36:48PM +0100, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: sungbyeongchan <tjdqudcks0424@naver.com>
> 
> [ Upstream commit e498eb93f961db1a1dfdabd373500f0d4019c9a4 ]
> 
> Split virtqueues save descriptor flags and next indexes in desc_extra
> before publishing descriptors to the device. The detach path uses the
> shadow next index, but decides whether to continue by rereading the NEXT
> flag from the shared descriptor.
> 
> Use the shadow flags for the continuation decision as well. This keeps
> all detach metadata in the same driver-owned snapshot and avoids an
> unnecessary shared-ring read.
> 
> Fixes: 72b5e8958738 ("virtio-ring: store DMA metadata in desc_extra for split virtqueue")
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> Assisted-by: LLM
> Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> Message-ID: <20261008050423.32221-1-tjdqudcks0424@naver.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>


Please drop this one again, together with 334/588 and 335/588.

These are the same three patches that were dropped from 6.18.66 [1][2][3][4],
6.18 still lacks 03f05c4eeb7b ("virtio_ring: determine descriptor flags
at one time").

6.18.68-rc1 fails on all the TI AM62 boards that booted it in our CI,
same as 6.18.66-rc2.
The rpmsg channels with the R5F are never created and the boards end up
with hung tasks:

[   10.986704] virtio_rpmsg_bus virtio0: rpmsg host is online
[   20.508697] rtc-ds1307 0-0032: write error -110
[   21.532672] rtc-ds1307 0-0032: read error -110
...
[  362.974700] wm8904 1-001a: ASoC error (-110): at snd_soc_component_update_bits() on wm8904.1-001a for register: [0x0000005a]
[  363.486709] INFO: task kworker/1:5:56 blocked for more than 120 seconds.
[  363.500351]       Not tainted 6.18.68-rc1-8.2-devel #1

[1] https://lore.kernel.org/all/20261126173920.GA180459@francesco-nb/
[2] https://lore.kernel.org/all/2b6444b1-c81f-4ea6-8981-9bd4bdcbab2c@gmail.com/
[3] https://lore.kernel.org/all/2026-11-26-1-daily-reply-0020@kernel.org/
[4] https://lore.kernel.org/all/100e9459-ac70-4a3f-aed3-eefa395ebd78@kernel.org/

Francesco

