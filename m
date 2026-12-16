Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433348;
	b=lEIQKPMNeXfjazz6HTSGHsIeHqG93buKKlf8dfopNGC9t4zLJSh8zyoPaiDovY/8xslt
	 5+RZBLy/XHr4mw4pwG6Ur5dw7TOa/N4XvHYIdHWIVmt2hkhO76LVFKkIN9ta7SI3nl31R
	 8sh41pGwBZ9hz3pjTHgXTDkvueXKsR0kOHblV94NEICYLRlH9gvloezIoLdwAxjZUzt//
	 6PUCkDoLJfjBkfcOIz7K5hUBsmBKgZc/WwmYTYxFh21CpluiYSH+xleZ8kARXum6TMfjC
	 A56HLZ1z/W3XHBXDadYyp+TRmJYZlCYesrCLaHb+hZziYvz+xAJC8kLj4Shy7aSzDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wQ0urENq+s/uSNlXXUeMQEisewXq/pCJ4KTmK479hAA=;
	b=MWGobdCaK5SMTohL2SuzLOji/nZFa8wwZ9u56xtbHmDweaw1rPzmWglm7lWMX+p5r5s5
	 DvW5HMOJ0liO0SMGAsv9rEDdO19iRoECJ03figg7EUQmZFRd+OgJ1UdvnNfb+GTVgk6Cx
	 CMS7W3oMDvV0zdHHZjnk2abglDAO2QXcmYgjJymjnIxBFAxFq7oI+Ek9kqDtYH5vn/q0B
	 1dooxpGgNZpyVJ9unZKW1tPgBZ3KEii9CslTufkJ3ivPK7BQzBJpeS8hxjKbR+e6nizt5
	 wX88FpxA9qNpkdLcCnBFO0bmNroIqMzM7Hagz02P/wHp5uSQcBPPSJvZQCkLFt00lYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M0kenvFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CD0606A31D;
	Wed, 16 Dec 2026 15:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M0kenvFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0DB1F00936;
	Wed, 16 Dec 2026 15:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433348;
	bh=wQ0urENq+s/uSNlXXUeMQEisewXq/pCJ4KTmK479hAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M0kenvFcdEhrd5LCo1tc8BsPIxB5cWCMtv+8kfhB+YlbFHEjpkBsgody/lLSEM0rs
	 CX7X1BM8NWtvEQBwkPtj/9ArrrDD/77viU7pMZHprrUEeYJ2PdNCly6fzpeoEs4hQg
	 1eQlMOJ77nmUwhWcyx2IFnWnIumX5aFYEmp16rpU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adriana Kobylak <anoo@us.ibm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0173/1124] tools/bootconfig: Makefile: Create destination directory
Date: Wed, 16 Dec 2026 15:38:34 +0100
Message-ID: <20261216145346.892396397@linuxfoundation.org>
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

From: Adriana Kobylak <anoo@us.ibm.com>

[ Upstream commit 8a0224da5f808694b1fd0d00e26f0c8dcad179b5 ]

The DESTDIR path may not be available to the caller, such as
when compiling the bootconfig tool from a Yocto native recipe. If
the parent directory exists but bindir does not, install instead
creates an executable file named after the directory.

Create the destination directory before installing bootconfig.

Link: https://lore.kernel.org/all/59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 3cb8066d5141b..c147ec6bbcb55 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:
-- 
2.53.0



