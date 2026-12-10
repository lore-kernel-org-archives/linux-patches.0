Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916432;
	b=2PAxST4sFNQv0nKRSEtSRvP5troCoATPSXmcVIGSnBmZ9Gy8xFEp2qihzdZUo1fdZNnT
	 Gd1exfdC1NT4gKjYUma/wsAcYDbWZb5omDodOaLkNMiB6zN2pEdrq5XOF0g5HzRnxoHa7
	 +70E9dJ4gDMt9Ovwa34v9WiC+njlR2bIrxhuPfMm85xuWVSEfazuxTJcGd5taKZdJehtz
	 p1ONaxjPoJc2F6HkaRGf+VpGEkt+QVP/xZ1jnglK6wvn/JdISZ0wJkKM5hvmFYh7bFgVb
	 IdoRK/31eQF0jl8is61ejwfmwTrqz2yPoBPTZe7GvsPWofd8NVg/3E0FAwybh8Z5o/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=klT6fgnPqTM7dEmDQhTEbyP0KfZy1Db8wiLZYHVoFyg=;
	b=ize0rpnnqCi2sflVGaiZVYlS2TNZGlmzU0az+kdI6eVOW+VI4fCTyaZ3RLajUAL7zYjM
	 jw/EJ9+FkeZ23gUIlUJV7244ImQJZygRJJK1M0OWoS4YSXsBQrGuG0UinkOgzMhhY1g+h
	 /fLHGHEsJ3EOSYGvXXNSjkhTCW0E+tvAfyPVPtMYeld7wPYJCut37RDVQoPrzP+fjximL
	 9OF0/sx0IVmZBXqq+n+bfoq54wClLYeqKT9f1lnsMoGfmDDrxSpAe/tcWYXX9Ei5ACI4t
	 XJkvQoAr5QZQGhr7Zx2h0ns9eYsirik8GW5XXnNRyYjlDE+TTmWnmLyc0wMvbOZeYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h+uzmGEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247DA606A31A;
	Thu, 10 Dec 2026 15:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h+uzmGEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32BBB1F00A04;
	Thu, 10 Dec 2026 15:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916431;
	bh=klT6fgnPqTM7dEmDQhTEbyP0KfZy1Db8wiLZYHVoFyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h+uzmGEhu5Byc0lV2iIaXEhskPw2+E/cBormzP/kojphBTBvKyoj90CVWWVHAqn9r
	 PopQhREm12t3IsyWBRZK0CA3x6I0koJNKXJHZYWW6nJ9pfXeLKvpMnm1kTgaUx1MlY
	 rOLElWEMSf9ws+UeSPHgiLkgDW8C+a9Tqdu2Ssnc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aristo Chen <aristo.chen@canonical.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 373/502] net: dsa: felix: fix NULL pointer dereference in felix_port_enable()
Date: Thu, 10 Dec 2026 14:38:41 +0100
Message-ID: <20261210134033.051679565@linuxfoundation.org>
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

From: Aristo Chen <aristo.chen@canonical.com>

[ Upstream commit 469b61e4be88bc671dabe802e11f706b1ea7aa15 ]

DSA registers the user ports in dsa_tree_setup_ports() before it sets
conduit->dsa_ptr in dsa_tree_setup_conduit(). On teardown, it clears
conduit->dsa_ptr in dsa_tree_teardown_conduit() before
dsa_tree_teardown_ports() removes the user ports. RTNL is not held
across either pair of steps, so user space can open a user port while
conduit->dsa_ptr is NULL.

In NPI mode, felix_port_enable() calls felix_cpu_port_for_conduit().
For a physical conduit, that function reads the CPU port index through
conduit->dsa_ptr without checking for NULL. This caused an oops on an
LS1028A RDB when systemd-networkd tried to open a user port while the
switch was being probed again at runtime:

  [  166.722423] Unable to handle kernel access to user memory outside uaccess routines at virtual address 0000000000000028
  [  166.816908] Internal error: Oops: 0000000096000004 [#1]  SMP
  [  166.961766] pc : felix_cpu_port_for_conduit.isra.0+0x90/0xb8 [mscc_felix_dsa_lib]
  [  166.969289] lr : felix_port_enable+0x120/0x1a0 [mscc_felix_dsa_lib]

The oops left RTNL locked. Later operations that waited for RTNL hung,
and the board had to be power cycled.

NPI mode uses one CPU port for the whole switch. Changing the conduit
of a user port can move the NPI port to another CPU port, and the check
in felix_port_enable() keeps user ports that still use the old CPU port
down.

For a physical conduit, compare dp->cpu_dp->index with the NPI port
instead. DSA sets dp->cpu_dp before it registers the user port and
clears it only after it removes the user port, so the check keeps
working while conduit->dsa_ptr is NULL. As long as the physical
conduit is set up, conduit->dsa_ptr and dp->cpu_dp point to the same
CPU port, so the check gives the same result as before. LAG conduits
keep using felix_cpu_port_for_conduit(), which does not read dsa_ptr
for them.

Fixes: eca70102cfb1 ("net: dsa: felix: add support for changing DSA master")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Tested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Link: https://patch.msgid.link/20261119100710.129379-1-aristo.chen@canonical.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Changed conduit references to the existing master names in felix_port_enable(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/ocelot/felix.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/ocelot/felix.c b/drivers/net/dsa/ocelot/felix.c
index b0b4b4af9a1df..cf7fb0442e70b 100644
--- a/drivers/net/dsa/ocelot/felix.c
+++ b/drivers/net/dsa/ocelot/felix.c
@@ -1119,8 +1119,19 @@ static int felix_port_enable(struct dsa_switch *ds, int port,
 
 	if (ocelot->npi >= 0) {
 		struct net_device *master = dsa_port_to_master(dp);
+		int cpu;
 
-		if (felix_cpu_port_for_master(ds, master) != ocelot->npi) {
+		/* Do not use master->dsa_ptr for a physical master. It is
+		 * NULL before DSA sets up the master and after it tears it
+		 * down, and opening a user port can reach this check in both
+		 * cases.
+		 */
+		if (netif_is_lag_master(master))
+			cpu = felix_cpu_port_for_master(ds, master);
+		else
+			cpu = dp->cpu_dp->index;
+
+		if (cpu != ocelot->npi) {
 			dev_err(ds->dev, "Multiple masters are not allowed\n");
 			return -EINVAL;
 		}
-- 
2.53.0



