Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916325;
	b=d/S8kThe8fFbng606a4VA+Vx+MDjYLKkQ/FrBsoFphujMLlO1sUKTe/KrSNw1GSBdtg+
	 PJnbcmbhyBEIhVOInrUhQ1KR8eEsezHInBsy391ku6RlnA4wUBdOgd/ZqmcmT/g5GoD7L
	 MIsXiJRs7I7es1j1Qu9HUMplewdk5xueYN1/fPksv9Tr0i+UdJ+P/JMgCyMXDVWdGiMxB
	 6vxx6bkxy41nlNZtqUEAkNPJCOsE1ZQlqz7nwj792IZX+Kilzeyl8eIz26IeXqReh11+5
	 jlsVhXU2bTu+R3TGUpMNY7kgEyOzL4+xFDY+aHopMUZ705TyDhnZvc5waujd2j9m2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQJ2UiY6oecMhRz91B4qeFf2o5O9x3gC0zk+bkK4unc=;
	b=NsPWwLxsa1L5h361NacZDDEv7uOQ7WoDUSRH6N4jmR69rJOpTCsFy4kQPjT0cHzOU652
	 BGe7RZuhv+nEd1lk1KIVm+t0VZ2hm87W6e0q28F/pAF4Ko4XFz2xFVjcmH462QIkznDyh
	 vI3/C5htCI5HBzEalN/n90BQ+piOwFW7xqX9tBeibHBigTKUUnvjTv+ZrTxS9b4jIblp1
	 P2+125ZQtdlJFeman/yny+QTRig6on9Ryx1G/0uMTj+O37u4AI5BHqQtep2KaqGFLaxuv
	 fO4Sst9cWcs/WyEbqBwItwNxbpveUwnGaAfsBQwNRdzSrU2oWxZviTrvlh1EOGTl+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=doYwWidk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7A7606A31D;
	Thu, 10 Dec 2026 15:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=doYwWidk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CB201F0092B;
	Thu, 10 Dec 2026 15:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916324;
	bh=gQJ2UiY6oecMhRz91B4qeFf2o5O9x3gC0zk+bkK4unc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=doYwWidkX0e7+RBGPauAC2IZw+8podaPPe/8yDBiWToSFOQHBvkQI9ZwWHHlcm1ES
	 YUMf7nxNs7ImtHvy6a/aU8QdqexvjkQR3ESf10oSdGVmQsj3+9GJN7XoVUWwZFre5U
	 UNkgADaixi13nC67jUjHTkAPhMG/TXpKVINnRQkE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 337/502] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
Date: Thu, 10 Dec 2026 14:38:05 +0100
Message-ID: <20261210134032.111068487@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit e637b774416775d09540070ceecf972c59070d90 ]

Not enabling any transports no longer breaks the build.

Fixes: c0397c85b53d0bc6 ("firmware: arm_scmi: Use WARN_ON() to check configured transports")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/48c4bed8036dcb55f554f513ce2ae61807c5677d.1790684637.git.geert+renesas@glider.be
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
[ sashal: Applied the ARM_SCMI_HAVE_TRANSPORT help-text change in the parent Kconfig, where the symbol is still defined. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/Kconfig b/drivers/firmware/arm_scmi/Kconfig
index 9a41c1c91f71a..9f3ee213958f5 100644
--- a/drivers/firmware/arm_scmi/Kconfig
+++ b/drivers/firmware/arm_scmi/Kconfig
@@ -73,7 +73,7 @@ config ARM_SCMI_HAVE_TRANSPORT
 	bool
 	help
 	  This declares whether at least one SCMI transport has been configured.
-	  Used to trigger a build bug when trying to build SCMI without any
+	  Used to trigger a runtime warning when enabling SCMI without any
 	  configured transport.
 
 config ARM_SCMI_HAVE_SHMEM
-- 
2.53.0



