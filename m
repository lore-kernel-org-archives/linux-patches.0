Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444134;
	b=l6BNat/haV1kBj0sFxGLKVgMsz9rNgn6H9dv+dBivcvmH2aWeiXXayIEEM2TG/Y3zUdQ
	 aEhCV5IKRcjEvwCEKmYtt8CKiJSjo4zTlOM528qOmj8y2fFd3SyBn/KsBT34+d30OLe33
	 rCKMInhDsYi9s/DFmAr5Q4UlN3cdS2wW3ukniiOv/KEu3emM7YVk3mBc8CcQLcArCJWtP
	 r7KK30g5yAa4kJo6deSeFVYRY5ZS9vALhL/tStGMu2zUqc3H3dNZ1QS5fm1iJOjEdLZu+
	 Qt5Q8RK95BsBQKN7uuQUTJ/vZeqFqMBRvQuXanSBZiAWeEknnncv6oy0emTZ0lu9b7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvMVg1k6wY8UQ9Ocgg3ByDUncUZSKSUqiKxSMiVNRWQ=;
	b=N1fUixb3wHkT9d6tfTQpwqBqqxDAjrF62tdXux1IH6T7/TS0eA3Bi+UmBI6PpFfqvLEd
	 IQQ9R7ZD/0RsAaiF10gSBZ//CzBmtKpyC9bbDXFv9BhCU8h3vBFwgvi9hyk4iFEbXKaK2
	 2RZIMmo+WLJdfV/VCmdct1LwU7+pV5FMEHc3eKTuZJgeY+yCQJxwPGK/SG9oMsDdrGiCt
	 d2o+o162mNsPPJqsjAFSqO9WWeuCt7DljzMWE8Ta9CazMqdn7+eHzEDhXWlm4n/Mz2d72
	 itCBgtSZhWBJHd1XvWDVzfP0ctTJwdkB9vhjjPAkTwhRz7+EpPOpVTF1lmuAA6NPO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGMD3Gpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D0B606A31D;
	Wed, 16 Dec 2026 18:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGMD3Gpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C9F1F00936;
	Wed, 16 Dec 2026 18:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444133;
	bh=rvMVg1k6wY8UQ9Ocgg3ByDUncUZSKSUqiKxSMiVNRWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PGMD3GpyuU1/SxWn5cpIABZoUWez6DPLaO+VP/ozt9y8mzA0NuCD5FrGewb/5F/MH
	 RGeulIdX6v/8LEqTRaUxCKm4ff7T29bS+M1e7I+mzBZugtIUxHs7Mlj5dyMLW9DLrY
	 BhTPN2PIQzBL/Chy8OQ5A2+Fvx/qv2kYsQne9qus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 612/631] pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
Date: Wed, 16 Dec 2026 15:53:08 +0100
Message-ID: <20261216145310.532697979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Dario Binacchi <dario.binacchi@amarulasolutions.com>

commit 4ea9ccc93ed7c3e220541a668da49d2d3c4c9a04 upstream.

If devm_of_platform_populate() fails, the probe returns leaving the
power notifier registered on the bus power domain, while the memory
holding it is released. Remove it.

Fixes: 9cb6d1b39a8f ("soc: imx: imx8m-blk-ctrl: Scan subnodes and bind drivers to them")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-227073@kernel.org
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -344,10 +344,12 @@ static int imx8m_blk_ctrl_probe(struct p
 
 	ret = devm_of_platform_populate(dev);
 	if (ret)
-		goto cleanup_provider;
+		goto cleanup_notifier;
 
 	return 0;
 
+cleanup_notifier:
+	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 cleanup_provider:
 	of_genpd_del_provider(dev->of_node);
 cleanup_pds:


