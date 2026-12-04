Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384636;
	b=EuMLUzBbarVKfOvWn03pVB5ZTMS2ipJfeB+vFKLaZt6lKzA1Ogt1MjwIZiOeY0WyJgi8
	 rCl4SVnFJ/CNJUcd2FXz3Wzjl1gBLIT1WsNLVblljldvClIMUDYfdGJ4tGd2GAfnofVFM
	 6ECIQiLIQnqJql1FpBvwbFiXzPlBuaJFXtKdCnpiYh4zxz2am/9AK558aHbFFG2TTAp2O
	 o/+ACYThfdYaZiObhs6Uj4ec4mlGC0PPVR/zi1QykH3MwJikaTweSqNKgbXavWZFPRbrf
	 /bzJdLLqvD0+8Vfjh7ajOalGWTZ0AuQwr8/hb0G6QQ81epxlVHmtP7qfB+6g0kbxtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eHCdEhWaQiIlqkbApzG3DifRogGf0eP7LWeUDdEoS4g=;
	b=MvEasf8sr8jgvg5o5oBvcaCDeVsCVLR30nhQJ4DxU6eRgexCaAkRqZ7RAmUaaMqG7PEk
	 F4Zqh7qpr9iFfv97KGtLMXSB+5OGHsb5FCf6kZQCptC3UbVTvDfcML7u5ZaInrEF/gi4i
	 I5A/isEsXQuNHvCuVqZ9eHYuXd1c7LCTQvTm6ti6D++KDxtvp7Pj1TBmAxFFGibaXbsGa
	 0wOYJEllBIxgAhrTzjmcKcp+WznB8cz/kyRSpPANH4cW9bl6lSLEoBGPm9F3O046Bpcc+
	 fkx6MHhOjwx5PH7a1lE14dfHaRduET8VodSl3J5PcrkmsYMtu09kr4FEuAa1Fge54lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3p4YCjt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0876A606A33C;
	Fri,  4 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n3p4YCjt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09DD71F00931;
	Fri,  4 Dec 2026 11:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384635;
	bh=eHCdEhWaQiIlqkbApzG3DifRogGf0eP7LWeUDdEoS4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n3p4YCjtdtDphIkV/nTKwHzPrqtiducX+z9NfFIyquTdzRxbY/HOuVOWYTgo+Hwky
	 v5simO0mM9sH47CjcV3iyHi8qspZJ4oVbWwxrgJ1uV4K6RLZYx0yDHdceZ2gkOJd/L
	 wc5L0UJ6WfaHGqOPu8MOZU5mb6sjAi5huMGI5KlY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Li RongQing <lirongqing@baidu.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0230/1167] team: fix promisc/allmulti leak in team_port_add error path
Date: Fri,  4 Dec 2026 18:54:17 +0900
Message-ID: <20261204100708.061351096@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit ff618cb00a645f1e3f89068c5fbda3f3a7f4ae63 ]

team_port_add() increments the port's promiscuity and allmulti
counts before calling team_dev_type_check_change(). If the latter
fails, the error path does not undo these increments, leaving the
port in promiscuous and allmulti mode even though it was not
successfully added to the team.

Undo the promiscuity increment under err_set_slave_allmulti and the
allmulti increment under err_set_dev_type, so each error label only
reverts what was successfully applied, matching the cleanup performed
by team_port_del().

With the promiscuity rollback now living under err_set_slave_allmulti,
the inline dev_set_promiscuity(port_dev, -1) in the dev_set_allmulti()
failure branch becomes redundant: that branch already jumps to
err_set_slave_allmulti, which undoes the promiscuity increment. Drop
the inline call to avoid doing it twice.

Found by source code audit.

Fixes: 0ae9cfc454ea ("team: Move team device type change at the end of team_port_add")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261104015217.2222-1-lirongqing@baidu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/team/team_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index f28a9db42cabe..3ae6b6dab794a 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -1307,11 +1307,8 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 	/* set allmulti level to new slave */
 	if (dev->flags & IFF_ALLMULTI) {
 		err = dev_set_allmulti(port_dev, 1);
-		if (err) {
-			if (dev->flags & IFF_PROMISC)
-				dev_set_promiscuity(port_dev, -1);
+		if (err)
 			goto err_set_slave_allmulti;
-		}
 	}
 
 	err = team_dev_type_check_change(dev, port_dev);
@@ -1337,7 +1334,11 @@ static int team_port_add(struct team *team, struct net_device *port_dev,
 	return 0;
 
 err_set_dev_type:
+	if (dev->flags & IFF_ALLMULTI)
+		dev_set_allmulti(port_dev, -1);
 err_set_slave_allmulti:
+	if (dev->flags & IFF_PROMISC)
+		dev_set_promiscuity(port_dev, -1);
 err_set_slave_promisc:
 	__team_option_inst_del_port(team, port);
 
-- 
2.53.0



