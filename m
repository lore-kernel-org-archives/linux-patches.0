Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442793;
	b=BYw0TQg4EfWaTPG6Il2BqGSP7egewvY+JL4NGruQ2nx8X375Jkyjb1S3LdeqBscM0J/m
	 rPxy56Hp3SxW0PcOLbaMUuG99zirUErlzyWeaNT07/cjPTINta1d+EP6XS4tJKPXqur0j
	 H7pVUJURQ4XanCIJoeuds5No2y0a7qegjHzvL+9tKEyQ+dV8rBx8ZHDdWo69xuM98Y+aj
	 DVO1fgRXG9BlPHZW77ogkE0cA2ahsa3vj69VUAjvHgusPr+PbRmuUkVQLGWRVbi0cjYeh
	 2Q0qPTCgasAGjdkl+PUzu5EfTJYrE9tCU2CFFLBa2YwU/yTXrVQTbNZt7pRUDgTjJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=weXj65h1ABjiu+bt3e4mCDvXXPwV2R4YWwgLhK0xvkQ=;
	b=eYLhkyb5tsRdi2VkVw6HdRkx6HXziXBMLiWNXGIdHjRILAgzhQP9Q4Lw3ta0cqoUS4RA
	 GF/t5lJBHBb6NwRA1tneljgUAKjTWYyO5UaChzZqIOtk0zx27eF0MbipQlPtDrgHkHKL2
	 n6gMr3FCGxXMDpw5/ryJQYoQZD/5Z5gV2IpQKBJl+e0MTKtQ61JC189bSg4StTe13BgXX
	 8FyXjvkL5JfimfXs67V3eD4oXkBN8SFr+0qgMmuYCz3/axfys4GtrXflX5Jyqar0ohCDD
	 Dwk3kqcbfgAky7L6OvM+64rGZiGODBZs7v/biPUt7H1CZHnlL8OwOArImOcO19uR0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ka5uY73M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D72606A31D;
	Wed, 16 Dec 2026 17:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ka5uY73M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51EA1F00936;
	Wed, 16 Dec 2026 17:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442793;
	bh=weXj65h1ABjiu+bt3e4mCDvXXPwV2R4YWwgLhK0xvkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ka5uY73MPJ61oIgB8JvJy5OCyq4kq6Fca149an4S8V8m4kAv/qM9HsZoNHZHj7U7x
	 F6xcqne/BP+3d4+g6cRS/XFCsHGgeT/0tOH0YbXlZIUsRqAkDGFD6bZpow08lsdpKm
	 Is1nZjz/mz0fUYvmtmHRyawE4YdhIlMQy/rZ1uXs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 115/631] tools/bootconfig: Reject extra positional operands
Date: Wed, 16 Dec 2026 15:44:51 +0100
Message-ID: <20261216145257.131897662@linuxfoundation.org>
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

From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>

[ Upstream commit 2e0832921f48605fc64fc526fb7173cbde7bae9e ]

The bootconfig CLI accepts one input path but only checks whether a path
is missing. Commands with several operands act on the first one and can
report successful completion. For example, bootconfig -d first.img
second.img removes bootconfig from only the first image and exits zero.

Reject surplus operands before calling the command handler. Add tests
for list, apply and delete with an extra path.

Link: https://lore.kernel.org/all/6e1358cefd6ed85c1c264cfbe195b913a8a0aca1.1795650002.git.edumucelli@gmail.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/main.c             | 5 +++++
 tools/bootconfig/test-bootconfig.sh | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index fea5181aac7ae..3afda52355a1f 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -561,6 +561,11 @@ int main(int argc, char **argv)
 		return usage();
 	}
 
+	if (argc - optind > 1) {
+		pr_err("Error: Specify only one input path.\n");
+		return usage();
+	}
+
 	path = argv[optind];
 
 	if (apply)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 3d1e5c38ed70f..2bb5286575432 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -72,6 +72,11 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 echo "File size check"
 xpass test $new_size -eq $(stat -c %s $INITRD)
 
+echo "Reject an extra positional path"
+xfail $BOOTCONF -l $INITRD $OUTFILE
+xfail $BOOTCONF -a $TEMPCONF $INITRD $OUTFILE
+xfail $BOOTCONF -d $INITRD $OUTFILE
+
 echo "Delete command check"
 xpass $BOOTCONF -d $INITRD
 
-- 
2.53.0



