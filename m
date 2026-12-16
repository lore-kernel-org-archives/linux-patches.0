Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440366;
	b=3J7bcx5E+ORw6wLlzMZ4ocL0JXeZS1gUXfFdo8UbTJoL4StgXHxU9OFEfm1eE1/Q3Hrf
	 wHI5TK4JFJMzFjjWWLqN5Ty1JVuVXPH3deAtTA/SnoWvm6jYU/GlLfft5EjVyxXBlNvol
	 kbMu6lLZzhIRhqggyFbfKYqPbQkp5ArnXplHsO8MMqE05113C8sUp3A0yuVLO3RoDos31
	 PoVbglUPgIMkSo7BnuCA7XXNHqWr6IVDb1Wv9JzzwKgaHLZwW1ziSRChQ7ibMjcGjGjbr
	 fuPGxACeLPWe6Tw1jlSrjLh/ajGxC2cPsoermGzlPtfc1oH6+avP5peiBlnFc5Nt/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C/0jSQO779az5+y/78EDDaAnVo3Ch4ToEgtIw417vbA=;
	b=kK4m+7j2pT850efhGQ2g+wLPCEJnOGdS0pU5R8ry/+OWjb5+RlvAVCegZK+2T+Zd3GRb
	 fNajFGUPSvPRVaxsjv4OoG0zaArdBKNLd0D1lBGUM7pMlC/fdkE0jUenuTlBLoPBJK8xu
	 IJ7VCbounfburocj2XEp/Wu6UGwm5O0poFWJ27whf5M6H/Eun20ExSDC22MIpRjApi6/y
	 C5x+ZWGUa1lS7BWETuL1YTGtZhnE3gqvrY0U2nb+qWoaiwz9oRvtc+pfzzu59Wy3tb+5I
	 KOCR7cOXb91PDtvuQH4TYsxjjCC189ME9UZ8E6tuxBqUKu+q/7g8hKnx3U/ZshLyMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aDLFtKQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFCF606A31D;
	Wed, 16 Dec 2026 16:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aDLFtKQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256FC1F00936;
	Wed, 16 Dec 2026 16:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440366;
	bh=C/0jSQO779az5+y/78EDDaAnVo3Ch4ToEgtIw417vbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aDLFtKQBurQvkcY4gma1sNzLnxVvdI8F7cysb0oV9/aSLKkGguMCODPBaUD61ICxp
	 nctt4nb9DCodH/dUCiFvidp8YPCRckBr1Zyw4A921XSDYoXv/oI11cuY/iukaZHsSs
	 4jU02n8OpEYDAVlUnZThWwGpcIU3xWy6IfDh7rhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 042/747] netfilter: nf_nat: unregister and release hooks on error
Date: Wed, 16 Dec 2026 15:41:52 +0100
Message-ID: <20261216145306.695060978@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit cbdd39ce42530a193c56beb206a3356cb6d01016 upstream.

If nf_hook_entries_insert_raw() fails, the NAT hooks get never released,
resulting in a memleak.

Postpone setting nat_proto_net->nat_hook_ops when the hooks are
registered to simplify the error path to decide whether the nat hooks
need unwinding.

Fixes: 1cd472bf036c ("netfilter: nf_nat: add nat hook register functions to nf_nat")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_nat_core.c | 46 ++++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/net/netfilter/nf_nat_core.c b/net/netfilter/nf_nat_core.c
index 109c12fdc57d7..93d2cc79e11b5 100644
--- a/net/netfilter/nf_nat_core.c
+++ b/net/netfilter/nf_nat_core.c
@@ -1245,31 +1245,45 @@ int nf_nat_register_fn(struct net *net, u8 pf, const struct nf_hook_ops *ops,
 		}
 
 		ret = nf_register_net_hooks(net, nat_ops, ops_count);
-		if (ret < 0) {
-			mutex_unlock(&nf_nat_proto_mutex);
-			for (i = 0; i < ops_count; i++) {
-				priv = nat_ops[i].priv;
-				kfree_rcu(priv, rcu_head);
-			}
-			kfree_rcu(nat_ops, rcu);
-			return ret;
-		}
-
-		nat_proto_net->nat_hook_ops = nat_ops;
+		if (ret < 0)
+			goto err_free_hooks;
+	} else {
+		nat_ops = nat_proto_net->nat_hook_ops;
 	}
 
-	nat_ops = nat_proto_net->nat_hook_ops;
 	priv = nat_ops[hooknum].priv;
 	if (WARN_ON_ONCE(!priv)) {
-		mutex_unlock(&nf_nat_proto_mutex);
-		return -EOPNOTSUPP;
+		ret = -EOPNOTSUPP;
+		goto err_unregister_hooks;
 	}
 
 	ret = nf_hook_entries_insert_raw(&priv->entries, ops);
-	if (ret == 0)
-		nat_proto_net->users++;
+	if (ret)
+		goto err_unregister_hooks;
+
+	if (!nat_proto_net->nat_hook_ops)
+		nat_proto_net->nat_hook_ops = nat_ops;
+
+	nat_proto_net->users++;
 
 	mutex_unlock(&nf_nat_proto_mutex);
+
+	return 0;
+
+err_unregister_hooks:
+	if (nat_proto_net->nat_hook_ops) {
+		mutex_unlock(&nf_nat_proto_mutex);
+		return ret;
+	}
+	nf_unregister_net_hooks(net, nat_ops, ops_count);
+err_free_hooks:
+	mutex_unlock(&nf_nat_proto_mutex);
+	for (i = 0; i < ops_count; i++) {
+		priv = nat_ops[i].priv;
+		kfree_rcu(priv, rcu_head);
+	}
+	kfree_rcu(nat_ops, rcu);
+
 	return ret;
 }
 
-- 
2.53.0



