Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386054;
	b=kBTuSIXSMutNn1JUJnpNV4igAKQ3MCl05vLUgWoPZLRLRXhup36wBUTff3GLof8R/A74
	 XXdoNSU+AzW5CvF8MtAI5gQoTsJrU8v/Nam8EGamOktsGe3aXufDwLZlgmpS4Qk9TYLUl
	 qRRdctDDV8XBtOnhpnBLLM9Pk5FR408DkohJkLggLzVmKs4rs7cO0sL1GwmsC2zHXybRP
	 IU6q1/YaawNqJ9Yfgtg0Urh6tuJ2MwQZfG1JCOyKFWRGCrgVurgsDOkkVQvO3akXQyPNB
	 UwwQwAsn0he+a7LQmb+oWQsEMHpeWdIBdCJ7oAwJ46T2InOy/VIqbGniMpvTz3UAcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ivXy0MgqnngdJnnUVuR6gKw6wV60YjMwaYeqEAJ5FdE=;
	b=JRkK0LKusuUn655zy87XieS2XFn7/MleVTYoKlbu/h5Zednlkc59tejhi/aovQA0m5kn
	 2ZS+ffaB9AOvxd9KzKl3K4gN2E7+zfN218nOpbqFKcjJ205TkK0MYkx2Qsq6jT/fq/6ux
	 YlCHxDTJwQ2U3j1lawz+Rbf9Gd4cHbAeg8FytWh7aGYUGIeAn4clNIh2P2rYxmB5abt3C
	 MiM15TAsNZtu5qDzSuwMY1BCdEkX4JyP+pF04wRbUDqjdqbiKBw9PfNu+2BtVTig3QPu+
	 dA+agN2bpzUUuAur3BvpKGLRjCVLIJKzHIQ/9107Iy/thhvR972tbvkVF+vJ2GK3TeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d4lrmPHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE43606A32C;
	Fri,  4 Dec 2026 12:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d4lrmPHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3081F000C2;
	Fri,  4 Dec 2026 12:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386054;
	bh=ivXy0MgqnngdJnnUVuR6gKw6wV60YjMwaYeqEAJ5FdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d4lrmPHn1tgK6O+xjMCiqiFzoZtuAFR6Q5aAJUhHLE1Tru/UITyscX1NK7d6vYLWH
	 zKGBSxXvjawzHC9JAW0/asHHJmqj5hwUNUS1qIESayH9Mq+u0kPQGj0jnen61W90dD
	 wElwozzvOvdJ8nBeYUaLr5CG3UMUGpnrWLBt8/sQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	AutonomousCodeSecurity@microsoft.com,
	Allison Henderson <achender@kernel.org>,
	"Cen Zhang (Microsoft)" <blbllhy@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0766/1167] rds: tcp: unregister sysctl before tearing down listen socket
Date: Fri,  4 Dec 2026 19:03:13 +0900
Message-ID: <20261204100722.037622647@linuxfoundation.org>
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

From: Cen Zhang (Microsoft) <blbllhy@gmail.com>

[ Upstream commit 167e54c703ccd4fa028feb568b0d1002020cff86 ]

rds_tcp_exit_net() frees the per-netns RDS TCP listen socket via
rds_tcp_kill_sock() before unregistering the per-netns sysctl table.  Since
rds_tcp_skbuf_handler() derives the netns from
rtn->rds_tcp_listen_sock->sk, a concurrent sysctl write can race with
netns teardown and dereference the freed socket/sk.

KASAN reports the race as:

  BUG: KASAN: slab-use-after-free in rds_tcp_skbuf_handler+0x2aa/0x2e0
  rds_tcp_skbuf_handler              net/rds/tcp.c:721
  proc_sys_call_handler              fs/proc/proc_sysctl.c
  vfs_write                          fs/read_write.c
  __x64_sys_pwrite64                 fs/read_write.c

Fix this by unregistering the RDS TCP sysctl table before calling
rds_tcp_kill_sock().  unregister_net_sysctl_table() prevents new sysctl
handlers from starting and waits for in-flight handlers to finish, so
the listen socket can then be released safely. The fix was tested
against the linked reproducer.

Fixes: 7f5611cbc487 ("rds: sysctl: rds_tcp_{rcv,snd}buf: avoid using current->nsproxy")
Reported-by: AutonomousCodeSecurity@microsoft.com
Link: https://lore.kernel.org/all/20260719203718.9680-1-blbllhy@gmail.com
Reviewed-by: Allison Henderson <achender@kernel.org>
Signed-off-by: Cen Zhang (Microsoft) <blbllhy@gmail.com>
Link: https://patch.msgid.link/20260719210357.10179-1-blbllhy@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rds/tcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/rds/tcp.c b/net/rds/tcp.c
index 80d0e4c5b6aaf..76cdea73a9068 100644
--- a/net/rds/tcp.c
+++ b/net/rds/tcp.c
@@ -711,13 +711,13 @@ static void __net_exit rds_tcp_exit_net(struct net *net)
 {
 	struct rds_tcp_net *rtn = net_generic(net, rds_tcp_netid);
 
-	rds_tcp_kill_sock(net);
-
 	if (rtn->rds_tcp_sysctl)
 		unregister_net_sysctl_table(rtn->rds_tcp_sysctl);
 
 	if (net != &init_net)
 		kfree(rtn->ctl_table);
+
+	rds_tcp_kill_sock(net);
 }
 
 static struct pernet_operations rds_tcp_net_ops = {
-- 
2.53.0



