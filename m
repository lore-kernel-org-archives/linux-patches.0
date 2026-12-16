Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433187;
	b=HdtHpMb90u1fY+xIMMq78IEHOSCn7eJJZ57j9NVtYHhqhwQUgZ2GdmZQWFpoYER5p/fp
	 0jgzLhoSaD9Wa50Asou4Hv7PBwIeH05IS7EPAqMziSaDlQMAw3i0J6FB2fpz2eluuHUAw
	 6AlOxXBfC8dq3VsZcgmuEux7xaavvYYr9kK63PQXmJkwyQo6DPr6yiZePKnhfhzIBGwcb
	 5FrG1Lp7QXC6k02ywtnIsjWQdGIXeBQzmXz23KXh4u0hPVhWHuPCtWLn975B6xl0lbIXZ
	 xTSlBuXebB27wlmfNQ1kLLcpwykljjWw8Z13aPKNI7nyOAwTF/EECTNW1EsJ9qtENig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ldyU6YBFMG2WB/Vpn7p2qLhr9/9gxoLLePYzxUc3z3s=;
	b=h4FJGerqaa7EiMtC5OZUr0q+yG4Hwr1Vy/WBY5lIFR3kpkv25pQ8vjVY0slM8AmcUBdi
	 jfPWGfhzr9Z78ymthhtVQozCk+TV/sMFpX6XH2NSbeITSAr//xn2vLP7i8my9PaRrX7C3
	 u3L1Y4JrXLOqCfN6ZggefH9aaLFMw5VK40yY5qvkktpJnXLKDlYt5KwG2Efe32ei2dmJs
	 4OinbArqU6ZPsJIIRYyBvodXvaeJ8pObuN8yCVMTPMVtfK/S2zDjeQ+SOiDpe7kWgPfQL
	 C0ylgsJNS2zgzJZuYvtlh1btGWsl4rjsaqpvhxTijFMLKiFJW65MO/OriQPKugwee3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEdkwmby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F5C606A31D;
	Wed, 16 Dec 2026 14:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEdkwmby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009321F00936;
	Wed, 16 Dec 2026 14:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433186;
	bh=ldyU6YBFMG2WB/Vpn7p2qLhr9/9gxoLLePYzxUc3z3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YEdkwmbyJzdhqq5yVosPWSKjHAh38yoOfYiyvF0Uyk3MH0mlG1GGWWMI1QpihVRba
	 UARaPHTXST4L9FsnhTTaxuhrmn75nufHlRflBSdHFDntC5GrDAPxoWL1HEJ1LmeLO2
	 JfhLqiHvtZx4l+ZNKn7l68IdX8zstcaZhT1kjRrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0113/1124] tools/bootconfig: Reject extra positional operands
Date: Wed, 16 Dec 2026 15:37:34 +0100
Message-ID: <20261216145345.448655523@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 91d893e45aaea..d6bc41c587d73 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -596,6 +596,11 @@ int main(int argc, char **argv)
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
index 8524c2bc4e5d6..2b6d3a36087f1 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -72,6 +72,11 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 echo "File size check"
 xpass test $new_size -eq $(wc -c < $INITRD)
 
+echo "Reject an extra positional path"
+xfail $BOOTCONF -l $INITRD $OUTFILE
+xfail $BOOTCONF -a $TEMPCONF $INITRD $OUTFILE
+xfail $BOOTCONF -d $INITRD $OUTFILE
+
 echo "Delete command check"
 xpass $BOOTCONF -d $INITRD
 
-- 
2.53.0



