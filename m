Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381646;
	b=hHl/cgz+qHG7fe9y32LAUez5bYKSn9jivcpB3EsgD1WmJ3yYXEXWRRAQfiUOEOAGzM1f
	 pK9FcMRQk1tx1xfgzI+a4Ck8933NJG9JdSADCLUWf0614uLEffDjYei7xY0vXwkgXQvWa
	 YHAHYRaasxPtd2W1SnPYU00vVOCaEREgFTMD3W3Ms+jXhdl65PjNu+CDj/dPPRFcTx3b6
	 ixTGzXk/70LmsKBnYX6rxmp406Vvk+8HcS3hN86DBsxctULZZiNtDnmLZ6mBqZRBGDvIO
	 J2orN0jrMqQ1vXNS9qtBVYSYjFITY4CyYY1vgCQrjRPqmhMyq/THWi9ZE45keHy5nDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X1iakzrsikjvUsqpanawaPwJsMqqcJgQoA8QsFUzX3U=;
	b=0PtYGqoJi0DTUYbc9TTPuENSDC00PJOW+q2Q1+CmDkp7QSCpQTjEHnjZESe0wMy08HQM
	 Hw2AOyGPbde2ahX3ZlWMSxPuhNgZeIIq2BC1UDTDs733aMzh/NIcYshGfDrsE52Eg7v+k
	 ZIy1cz5wVZhN7OfxQwXBv9L82V1jcK2J4Mu3/OL2n5rFx6iPRzCkor6/ECLXim+sWh8e1
	 1msPsGvRnfkp2YH8e6iWGU8DD7bpC6jInIE4zdLa6m75IjJ7ETqGH+6uGtgRSe8Ylnoz5
	 7BYWfEgbVZzfcEzuuEGm+/XtrwunTZvYR+A/kkLle0ik7w8u+JerBiFiePXggkLikXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXw53Gds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D55606A338;
	Fri,  4 Dec 2026 10:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXw53Gds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39271F000CE;
	Fri,  4 Dec 2026 10:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381646;
	bh=X1iakzrsikjvUsqpanawaPwJsMqqcJgQoA8QsFUzX3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wXw53GdseqElxc4gHGYnJOZC4+F8yxUQRM6d7XdKXBczbAshsPgrtShbVDS6mPtLQ
	 gxJnuGxSieVmzG2/gcfcWtv2/L7f7glNJnnMil0uHPcf20oMQMz6AQQMD9ZxThCx1X
	 BPB3F1EtTu/1Mbm8CFcRxvLAXwgRRAV2bBBNgQfo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 114/703] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
Date: Fri,  4 Dec 2026 19:00:13 +0900
Message-ID: <20261204100630.839779818@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit e637b774416775d09540070ceecf972c59070d90 ]

Not enabling any transports no longer breaks the build.

Fixes: c0397c85b53d0bc6 ("firmware: arm_scmi: Use WARN_ON() to check configured transports")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/48c4bed8036dcb55f554f513ce2ae61807c5677d.1790684637.git.geert+renesas@glider.be
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/transports/Kconfig b/drivers/firmware/arm_scmi/transports/Kconfig
index 57eccf316e26b..66b10f511827c 100644
--- a/drivers/firmware/arm_scmi/transports/Kconfig
+++ b/drivers/firmware/arm_scmi/transports/Kconfig
@@ -5,7 +5,7 @@ config ARM_SCMI_HAVE_TRANSPORT
 	bool
 	help
 	  This declares whether at least one SCMI transport has been configured.
-	  Used to trigger a build bug when trying to build SCMI without any
+	  Used to trigger a runtime warning when enabling SCMI without any
 	  configured transport.
 
 config ARM_SCMI_HAVE_SHMEM
-- 
2.53.0



