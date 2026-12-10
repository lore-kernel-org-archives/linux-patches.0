Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917696;
	b=LE55TAnTf5C9wMlMNx5wopkkuagmy1onYGU1oth7sUDSQNDcyZi+vBiLK5LUSwllDpAZ
	 biVDpiu8KN/k3a9SNkUSMj9iTxZ1ydAhuJ9YxstQGSkxe1NWKHPJKrDmNhnJQyFceGcAL
	 AWbWsY3lDwhCATZHYyJjzuulOf4z26a4aPx7LhtZwV/VBf311iMVFD2uDmpMV/2g+96nd
	 KyVe0NOPy2C2WAPANyqK/O27CAIuu6sSZ0FqA9UwbFzTWV4VVXnLWL5OXl1fUqG53B85G
	 r4CxsZ9uJtT1bvYHZsvCESmTpZjRA+rsv1OvZSk3AeFe7ZeFJj2Kx32jMes1KcbZVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c516XaVHUCmhb7kUiMNR/AJnASRbt+G4W0R9NpRh/5g=;
	b=HnE1GJWSolin+SXaPSjJ8Dkx8qUl1qVYQm3EMvNJjrrMYVfZPyhDQKIoPUbV41L3uxTr
	 lZdbq0dvGKKQhxpt1K+VYUvuM5G2JwPFbWhHPHCGj55tFtGr6QsByNKIzSOH+ZGQFmi9X
	 1MZ1dP19p4kjaG92marquNMF/M3LzbkRtXXm8MR8TK4TDejg3jlc3kASq16K+qM5G8Mr1
	 1iorMeEi7iTPK129bgky6GMfCpCAyP++7yesnsjBgh3vyrtBhU1CpHLyma6QMCi5CGi2l
	 slj2YMM/3mPXg2qcnwnIeYx91m5y211uy3sIx6RH3v8CfrExY6SfptWfx/6mEUoNc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lv2vknyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86C606A327;
	Thu, 10 Dec 2026 15:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lv2vknyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93AE91F00936;
	Thu, 10 Dec 2026 15:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917696;
	bh=c516XaVHUCmhb7kUiMNR/AJnASRbt+G4W0R9NpRh/5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lv2vknyd+Uzo+/OUkRGhWUFSGatpPxsvq9eYBelMUWs6wGwouSnIZa5HO7aCn3+mI
	 UIiiqLDxs+RS0JKoeAHyU8drTMmrcXr7Nh+KjesbRoxBqD8zGl5S5drEc2RFptuvVP
	 NqbB6Rjw/0bm3i/X1qSvb2Tbr94ESzgdHqDqNLho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aristo Chen <aristo.chen@canonical.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 322/443] net: dsa: felix: fix NULL pointer dereference in felix_port_enable()
Date: Thu, 10 Dec 2026 14:38:45 +0100
Message-ID: <20261210134028.666872081@linuxfoundation.org>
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
[ sashal: Adapted the conduit names to this tree's older master names (dsa_port_to_master, felix_cpu_port_for_master, "Multiple masters" message) so the NULL-deref fix applies unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/ocelot/felix.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/ocelot/felix.c b/drivers/net/dsa/ocelot/felix.c
index 73da407bb0685..cd1658cc16835 100644
--- a/drivers/net/dsa/ocelot/felix.c
+++ b/drivers/net/dsa/ocelot/felix.c
@@ -1118,8 +1118,19 @@ static int felix_port_enable(struct dsa_switch *ds, int port,
 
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



