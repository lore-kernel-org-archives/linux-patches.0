Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917603;
	b=tJObrA2Pdx86mhN5/A2h0IfyVgfdkb7amA7BrlBNNSvfsjDKX0A901WXub9OtI1ow+OY
	 N4yf8MN/x2X9cBAjQgXCqsjLfg4vyxqwE8LLg5Vv5blVs79IoSQGzsvbuiKT+ifNn81pl
	 FZ2HKlEuyu5MnfH1l/PqzF14z620yDx2edvcqXyfNjvmrlQGNa4GQIM73RI+kQbNQ/ldn
	 /N2266QQ3snD2EwfztOBZArR7mBUN8nLd2bFIsTHM9vdZyHjmcMlo77x2rT1DQ6C0LZLD
	 qLgPA4sOZ10rcMBN0+gevXzQpCX2L8GQYXLLVSyi0g+cdZa5/pgDgs1e2TbfS6A2w/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ucJSc+zRqphAxRbTS44AVB79nXgNRKFD7ETi3qk5qVc=;
	b=a9aofCHNi7R7XPv11+osi6ke/x1Ryl7OV1cHVMqBdcckZtP/b3/YPumX31Sg12gSX9wa
	 GrbJygXQ/FBrn3V3BWoYg1lLvwoxfoki0oRyvNGSPkjEtA/5bRjtfkcSgX0GHQNrcqyK+
	 lqES73iwaYD9Et/u9Izi37D5CKWXDFthej6xBxIich4uFKQ8XgeFPg/52JDWdIJBxDPRT
	 KPX5Hp67ET+rfgg2jPTOOxcriRYXZT6SQS4P/B/0n/YPxrYaxmL3hHG5kqI4OUvw78pPs
	 mFzqWHQk+GfasNKQvFLgfW9D8ppJ9FSvdi/jRtchrMhdlxs2YbYpZuaB80ItyNIeSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MnXylSIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3705606A31A;
	Thu, 10 Dec 2026 15:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MnXylSIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 437901F00936;
	Thu, 10 Dec 2026 15:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917602;
	bh=ucJSc+zRqphAxRbTS44AVB79nXgNRKFD7ETi3qk5qVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MnXylSIybPed9E5z8L+YgKXQxP2sC7EBF70FYEnXuWgTVlbEiC4VU7qFnlz+dgPsC
	 qXMXgl2YVDyIRRAQNy0fGc/YnAsFAwfG0/+uitofpBJBc9JR2p2208ZBxdNR1MXR3E
	 acQThLKfbneONlXxjNgCEiCx6nLuPH9agqyx7vr0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 288/443] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
Date: Thu, 10 Dec 2026 14:38:11 +0100
Message-ID: <20261210134027.769056013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit e637b774416775d09540070ceecf972c59070d90 ]

Not enabling any transports no longer breaks the build.

Fixes: c0397c85b53d0bc6 ("firmware: arm_scmi: Use WARN_ON() to check configured transports")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/48c4bed8036dcb55f554f513ce2ae61807c5677d.1790684637.git.geert+renesas@glider.be
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
[ sashal: Applied the one-line Kconfig help text change to drivers/firmware/arm_scmi/Kconfig instead of transports/Kconfig, since this tree has no transports/ directory. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/Kconfig b/drivers/firmware/arm_scmi/Kconfig
index a14f65444b350..e4aed12f277d3 100644
--- a/drivers/firmware/arm_scmi/Kconfig
+++ b/drivers/firmware/arm_scmi/Kconfig
@@ -27,7 +27,7 @@ config ARM_SCMI_HAVE_TRANSPORT
 	bool
 	help
 	  This declares whether at least one SCMI transport has been configured.
-	  Used to trigger a build bug when trying to build SCMI without any
+	  Used to trigger a runtime warning when enabling SCMI without any
 	  configured transport.
 
 config ARM_SCMI_HAVE_SHMEM
-- 
2.53.0



